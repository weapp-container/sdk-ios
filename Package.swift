// swift-tools-version: 5.9
import PackageDescription
let package = Package(
    name: "WeappContainer",
    platforms: [.iOS(.v16)],
    products: [.library(name: "WeappContainer", targets: ["WeappContainer"])],
    targets: [
        .binaryTarget(name: "WeappContainerNative", url: "https://github.com/weapp-container/sdk-ios/releases/download/v0.1.0-preview.7.2/WeappContainerNative-0.1.0-preview.7.2.xcframework.zip", checksum: "81ea51bee342679983260ce38ddfd2c6039b4a27e2c6ff6070e6abeb6e9a73b3"),
        .target(name: "WeappContainer", dependencies: ["WeappContainerNative"], linkerSettings: [
            .linkedLibrary("c++"), .linkedLibrary("z"), .linkedLibrary("iconv"),
            .linkedFramework("UIKit"), .linkedFramework("Metal"), .linkedFramework("QuartzCore"),
            .linkedFramework("CoreGraphics"), .linkedFramework("CoreText"), .linkedFramework("CoreFoundation"),
            .linkedFramework("Security"), .linkedFramework("SystemConfiguration"),
            .linkedFramework("AVFoundation"), .linkedFramework("CoreImage"), .linkedFramework("CoreBluetooth"),
            .linkedFramework("CoreLocation"), .linkedFramework("CoreMotion"), .linkedFramework("Network"),
            .linkedFramework("AudioToolbox"), .linkedFramework("CryptoKit"),
            .linkedFramework("Contacts"), .linkedFramework("ContactsUI"), .linkedFramework("EventKit"), .linkedFramework("EventKitUI"),
            .linkedFramework("VisionKit"), .linkedFramework("Vision"), .linkedFramework("PhotosUI"), .linkedFramework("CoreNFC"), .linkedFramework("LocalAuthentication")
        ])
    ]
)
