// swift-tools-version:5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "PipecatClientIOSDaily",
    platforms: [
        .iOS(.v13),
        // macOS declared so this package's metadata is consistent with
        // our PipecatClientIOS fork's platforms, satisfying SPM
        // resolution. The Daily binary itself ships no macOS slice —
        // any actual macOS target that depends on this package fails
        // at link time. We don't depend on this package from our Mac
        // target; only Kaveri-iOS does.
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "PipecatClientIOSDaily",
            targets: ["PipecatClientIOSDaily"]),
    ],
    dependencies: [
        // Repointed to our cross-platform fork (subrih/pipecat-client-ios-mac).
        // Identical source, only Package.swift platforms differ
        // (.macOS(.v12) added). This is the dedupe key SPM uses when
        // resolving — having Daily and our future SmallWebRTC client both
        // depend on the *same* PipecatClientIOS URL avoids the duplicate-
        // package conflict at build time.
        .package(url: "https://github.com/subrih/pipecat-client-ios-mac.git", branch: "mac-platforms"),
        .package(url: "https://github.com/daily-co/daily-client-ios.git", from: "0.35.0")
    ],
    targets: [
        .target(
            name: "PipecatClientIOSDaily",
            dependencies: [
                .product(name: "PipecatClientIOS", package: "pipecat-client-ios-mac"),
                .product(name: "Daily", package: "daily-client-ios")
            ]),
        .testTarget(
            name: "PipecatClientIOSDailyTests",
            dependencies: ["PipecatClientIOSDaily"]),
    ]
)
