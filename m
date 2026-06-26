From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.7.2
Date: Fri, 26 Jun 2026 19:16:07 +0000
Message-ID: <534196.c4812695522@nixpkgs.nixlore.dev>
In-Reply-To: <534196@nixpkgs.nixlore.dev>
References: <534196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534196#issuecomment-4812695522
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[        ] [ +217 ms] Unhandled exception:
[        ]            Exception: Failed to generate CMake project: CMake Error at CMakeLists.txt:19 (project):
[        ]              The CMAKE_C_COMPILER:
[        ]                aarch64-linux-gnu-gcc
[        ]              is not a full path and was not found in the PATH.
[        ]              Tell CMake where to find the compiler by setting either the environment
[        ]              variable "CC" or the CMake cache entry CMAKE_C_COMPILER to the full path to
[        ]              the compiler, or to the compiler name if it is in the PATH.
[        ]            CMake Error at CMakeLists.txt:19 (project):
[        ]              The CMAKE_CXX_COMPILER:
[        ]                aarch64-linux-gnu-g++
[        ]              is not a full path and was not found in the PATH.
[        ]              Tell CMake where to find the compiler by setting either the environment
[        ]              variable "CXX" or the CMake cache entry CMAKE_CXX_COMPILER to the full path
[        ]              to the compiler, or to the compiler name if it is in the PATH.
[        ]            #0      RunCMakeBuilder.run (package:native_toolchain_cmake/src/builder/run_builder.dart:179:9)
[        ]            <asynchronous suspension>
[        ]            #1      CMakeBuilder.run (package:native_toolchain_cmake/src/builder/builder.dart:344:5)
[        ]            <asynchronous suspension>
[        ]            #2      main.<anonymous closure> (file:///nix/store/lw36r03y4br2mfl8kx3yfwwvcrdd4fa6-pub-webcrypto-0.6.1/hook/build.dart:52:5)
[        ]            <asynchronous suspension>
[        ]            #3      build (package:hooks/src/api/build_and_link.dart:191:5)
[        ]            <asynchronous suspension>
[        ]            #4      main (file:///nix/store/lw36r03y4br2mfl8kx3yfwwvcrdd4fa6-pub-webcrypto-0.6.1/hook/build.dart:24:3)
[        ]            <asynchronous suspension>
[        ] [   +9 ms]   Building assets for package:webcrypto failed.
[        ]              build.dart returned with exit code: 255.
[        ]              To reproduce run:
[        ]              (cd /nix/store/lw36r03y4br2mfl8kx3yfwwvcrdd4fa6-pub-webcrypto-0.6.1/; /nix/store/k4kp67rfydbki9iwmn6aiyajwflwdznv-flutter-wrapped-3.44.2-sdk-links/bin/cache/dart-sdk/bin/dart --packages=/build/source/.dart_tool/package_config.json /build/source/.dart_tool/hooks_runner/webcrypto/4069d13d01/hook.dill --config=/build/source/.dart_tool/hooks_runner/webcrypto/4069d13d01/input.json )
[        ]              stderr:
[        ]              Unhandled exception:
[        ]            Exception: Failed to generate CMake project: CMake Error at CMakeLists.txt:19 (project):
[        ]              The CMAKE_C_COMPILER:
[        ]                aarch64-linux-gnu-gcc
[        ]              is not a full path and was not found in the PATH.
[        ]              Tell CMake where to find the compiler by setting either the environment
[        ]              variable "CC" or the CMake cache entry CMAKE_C_COMPILER to the full path to
[        ]              the compiler, or to the compiler name if it is in the PATH.
[        ]            CMake Error at CMakeLists.txt:19 (project):
[        ]              The CMAKE_CXX_COMPILER:
[        ]                aarch64-linux-gnu-g++
[        ]              is not a full path and was not found in the PATH.
[        ]              Tell CMake where to find the compiler by setting either the environment
[        ]              variable "CXX" or the CMake cache entry CMAKE_CXX_COMPILER to the full path
[        ]              to the compiler, or to the compiler name if it is in the PATH.
[        ]            #0      RunCMakeBuilder.run (package:native_toolchain_cmake/src/builder/run_builder.dart:179:9)
[        ]            <asynchronous suspension>
[        ]            #1      CMakeBuilder.run (package:native_toolchain_cmake/src/builder/builder.dart:344:5)
[        ]            <asynchronous suspension>
[        ]            #2      main.<anonymous closure> (file:///nix/store/lw36r03y4br2mfl8kx3yfwwvcrdd4fa6-pub-webcrypto-0.6.1/hook/build.dart:52:5)
[        ]            <asynchronous suspension>
[        ]            #3      build (package:hooks/src/api/build_and_link.dart:191:5)
[        ]            <asynchronous suspension>
[        ]            #4      main (file:///nix/store/lw36r03y4br2mfl8kx3yfwwvcrdd4fa6-pub-webcrypto-0.6.1/hook/build.dart:24:3)
[        ]            <asynchronous suspension>
[        ]              stdout:
[        ]              webcrypto: building native asset for linux-arm64.
[        ] [+14140 ms] kernel_snapshot_program: Complete
```
getting closer
