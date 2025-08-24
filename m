From: "re-ynd" <re-ynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: Unable to build apk
Date: Sun, 24 Aug 2025 10:14:48 +0000
Message-ID: <436427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436427
X-GitHub-Login: re-ynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Unable to build android apk using the latest flutter (v 3.35.1) package.

### Steps to reproduce
```bash
flutter create -e temp --platforms android
cd temp
flutter build -v apk
```
### Expected behaviour

The flutter app should build for android and generate an apk

### Screenshots

_No response_

### Relevant log output
```console
[  +43 ms] Artifact Instance of 'MaterialFonts' is not required, skipping update.
[   +3 ms] Artifact Instance of 'GradleWrapper' is not required, skipping update.
[        ] Artifact Instance of 'AndroidGenSnapshotArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'AndroidInternalBuildArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IOSEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterWebSdk' is not required, skipping update.
[        ] Artifact Instance of 'LegacyCanvasKitRemover' is not required, skipping update.
[        ] Artifact Instance of 'FlutterSdk' is not required, skipping update.
[        ] Artifact Instance of 'WindowsEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'MacOSEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'LinuxEngineArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'LinuxFuchsiaSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'MacOSFuchsiaSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterRunnerSDKArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FlutterRunnerDebugSymbols' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'IosUsbArtifacts' is not required, skipping update.
[        ] Artifact Instance of 'FontSubsetArtifacts' is not required, skipping update.
[  +60 ms] Skipping pub get: version match.
[  +92 ms] Generating /tmp/temp/android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java
[  +11 ms] Skipping generating GeneratedPluginRegistrant.java because it is up-to-date.
[  +48 ms] executing: /nix/store/xxv57zr9hj35hc0k1ah076v7w0pp53hc-android-studio-stable-2025.1.2.11-unwrapped/jbr/bin/java -version
[   +7 ms] Exit code 127 from: /nix/store/xxv57zr9hj35hc0k1ah076v7w0pp53hc-android-studio-stable-2025.1.2.11-unwrapped/jbr/bin/java -version
[        ] Could not start dynamically linked executable:
/nix/store/xxv57zr9hj35hc0k1ah076v7w0pp53hc-android-studio-stable-2025.1.2.11-unwrapped/jbr/bin/java
           NixOS cannot run dynamically linked executables intended for generic
           linux environments out of the box. For more information, see:
           https://nix.dev/permalink/stub-ld
[  +13 ms] Top-level Gradle build file not found, skipping migration of task "clean".
[        ] Android Studio version could not be detected, skipping Gradle-Java version compatibility check.
[  +21 ms] CMake project not found, skipping support Android 15 16k page size migration.
[   +6 ms] Using gradle from /tmp/temp/android/gradlew.
[  +63 ms] LocalFile: '/tmp/temp/android/build.gradle.kts' doesn't provide an AGP version. Checking settings.
[   +7 ms] LocalFile: '/tmp/temp/android/settings.gradle.kts' provides AGP version: 8.9.1
[  +20 ms] Running Gradle task 'assembleRelease'...
[   +2 ms] executing: [/tmp/temp/android/] /tmp/temp/android/gradlew --full-stacktrace --info -Pverbose=true
-Ptarget-platform=android-arm,android-arm64,android-x64 -Ptarget=lib/main.dart -Pbase-application-name=android.app.Application
-Pdart-defines=RkxVVFRFUl9WRVJTSU9OPTMuMzUuMQ==,RkxVVFRFUl9DSEFOTkVMPXN0YWJsZQ==,RkxVVFRFUl9HSVRfVVJMPWh0dHBzOi8vZ2l0aHViLmNvbS9mbHV0dGVyL2ZsdXR0ZXIuZ2l0,R
kxVVFRFUl9GUkFNRVdPUktfUkVWSVNJT049bml4cGtnczAwMA==,RkxVVFRFUl9FTkdJTkVfUkVWSVNJT049MWU5YTgxMWJmOA==,RkxVVFRFUl9EQVJUX1ZFUlNJT049My45LjA=
-Pdart-obfuscation=false -Ptrack-widget-creation=true -Ptree-shake-icons=true assembleRelease
[ +545 ms] Initialized native services in: /home/chandanp/.gradle/native
[        ] Initialized jansi services in: /home/chandanp/.gradle/native
[ +291 ms] The client will now receive all logging from the daemon (pid: 83631). The daemon log file:
/home/chandanp/.gradle/daemon/8.12/daemon-83631.out.log
[        ] Starting 3rd build in daemon [uptime: 10 mins 37.821 secs, performance: 99%, GC rate: 0.00/s, heap usage: 0% of 8 GiB, non-heap usage: 2% of 4
GiB]
[        ] Using 12 worker leases.
[        ] Now considering [/tmp/temp/android] as hierarchies to watch
[        ] Watching the file system is configured to be enabled if available
[        ] File system watching is active
[        ] Starting Build
[        ] Now considering [/nix/store/khb39qzyzbmp5yv3c16lh74qxiixah52-flutter-wrapped-3.35.1-sdk-links/packages/flutter_tools/gradle, /tmp/temp/android]
as hierarchies to watch
[  +31 ms] Running Gradle task 'assembleRelease'... (completed in 864ms)
[  +44 ms] "flutter apk" took 1,271ms.
[  +60 ms] Gradle task assembleRelease failed with exit code 1
[   +1 ms]
           #0      throwToolExit (package:flutter_tools/src/base/common.dart:34:3)
           #1      AndroidGradleBuilder.buildGradleApp (package:flutter_tools/src/android/gradle.dart:600:7)
           <asynchronous suspension>
           #2      AndroidGradleBuilder.buildApk (package:flutter_tools/src/android/gradle.dart:239:5)
           <asynchronous suspension>
           #3      BuildApkCommand.runCommand (package:flutter_tools/src/commands/build_apk.dart:131:5)
           <asynchronous suspension>
           #4      FlutterCommand.run.<anonymous closure> (package:flutter_tools/src/runner/flutter_command.dart:1581:27)
           <asynchronous suspension>
           #5      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
           <asynchronous suspension>
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           <asynchronous suspension>
           #7      FlutterCommandRunner.runCommand.<anonymous closure> (package:flutter_tools/src/runner/flutter_command_runner.dart:499:9)
           <asynchronous suspension>
           #8      AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
           <asynchronous suspension>
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:438:5)
           <asynchronous suspension>
           #10     run.<anonymous closure>.<anonymous closure> (package:flutter_tools/runner.dart:98:11)
           <asynchronous suspension>
           #11     AppContext.run.<anonymous closure> (package:flutter_tools/src/base/context.dart:154:19)
           <asynchronous suspension>
           #12     main (package:flutter_tools/executable.dart:101:3)
           <asynchronous suspension>


[        ] Running 1 shutdown hook
[   +1 ms] Shutdown hooks complete
[ +109 ms] exiting with code 1
```
### Additional context

I am wondering if this error is related to https://github.com/NixOS/nixpkgs/issues/395096.

In that a patch similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/versions/3_32/patches/gradle-flutter-tools-wrapper.patch might need to be added to https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/flutter/versions/3_35/patches

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

@ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024 @mkg20001 @RossComputerGuy @FlafyDev @hacker1024 @mkg20001 @RossComputerGuy @FlafyDev @hacker1024

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436427
