// swift-tools-version: 5.9
import PackageDescription

// Lumen 采集端 SDK：嵌入被调试 App 的 LumenServer（只应在 Debug 构建中使用），以预编译的 XCFramework 发布。
// LumenLite：线上版本可用的轻量导出库（iOS / Mac Catalyst，纯 ObjC 静态库），把界面现场导出为 .lumen 离线归档。
// Mac 端的 Lumen.app 与 lumen 命令行工具请从 Releases 下载安装包。
// 本文件由源码仓库的 Scripts/sync_distribution.sh 从 Distribution-template/Package.swift 同步，请勿在发布仓库里直接修改。
let package = Package(
    name: "Lumen",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .macCatalyst(.v15),
        .tvOS(.v15),
        .visionOS(.v1),
    ],
    products: [
        // 接入被调试 App：在 Debug 构建中调用 LumenServer.start()
        .library(name: "LumenServer", targets: ["LumenServer"]),
        // 线上版本导出界面现场：静态库，不调用就不执行任何代码，可以进 Release 构建
        .library(name: "LumenLite", targets: ["LumenLite"]),
    ],
    targets: [
        .binaryTarget(
            name: "LumenServer",
            url: "https://github.com/wangwanjie/Lumen/releases/download/v0.3.8/LumenServer_v0.3.8.xcframework.zip",
            checksum: "0e73ab5e3c535d391ce14537776a432aa1f12d6510df439b2603f1ad26d982a4"
        ),
        // 静态库 xcframework（iOS 真机、模拟器、Mac Catalyst 切片），头文件目录带 module.modulemap，可直接 import LumenLite
        .binaryTarget(
            name: "LumenLite",
            url: "https://github.com/wangwanjie/Lumen/releases/download/v0.3.8/LumenLite_v0.3.8.xcframework.zip",
            checksum: "51f4fd3844049a4887be90417182f77e99282584a1969e38779a3223a0277ba5"
        ),
    ]
)
