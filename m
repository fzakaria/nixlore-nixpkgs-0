From: "schnow265" <schnow265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: whisper-cpp
Date: Wed, 22 Jul 2026 18:39:31 +0000
Message-ID: <544635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544635
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Open Terminal
2. Run `nix-shell -p whisper-cpp`
3. Observe build failure

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/i0xyc1i8sci4g7ccpmq8xfavgwv9cr1v-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/ix1g1254fgp7a61s1ac6h09h94qich0i-download-models.patch
patching file models/download-ggml-model.sh
Hunk #5 succeeded at 138 (offset 6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/share/doc/whisper-cpp -DCMAKE_INSTALL_INFODIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/include -DCMAKE_INSTALL_SBINDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7/lib -DCMAKE_STRIP=/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/9klsh9blh7aizxv77an1pcmhwk8j9pxv-whisper-cpp-1.8.7 -DWHISPER_BUILD_EXAMPLES:BOOL=TRUE -DGGML_CUDA:BOOL=FALSE -DGGML_HIPBLAS:BOOL=FALSE -DGGML_VULKAN:BOOL=FALSE -DWHISPER_SDL2:BOOL=TRUE -DGGML_LTO:BOOL=TRUE -DGGML_NATIVE:BOOL=FALSE -DBUILD_SHARED_LIBS:BOOL=TRUE -DWHISPER_COREML:BOOL=TRUE -DWHISPER_COREML_ALLOW_FALLBACK:BOOL=TRUE -DCMAKE_C_FLAGS:STRING=-D__ARM_FEATURE_DOTPROD=1 -DGGML_METAL:BOOL=TRUE -DGGML_METAL_EMBED_LIBRARY:BOOL=TRUE
[0mCMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

[0m
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Git: /nix/store/01258rj9fvamcl4bf7yjffysmwyvd72i-git-2.54.0/bin/git (found version "2.54.0")
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
-- The ASM compiler identification is Clang with GNU-like command-line
-- Found assembler: /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang
-- Setting GGML_NATIVE_DEFAULT to OFF
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
[33mCMake Warning at ggml/src/CMakeLists.txt:64 (message):
  IPO is not supported: Change Dir:
  '/nix/var/nix/builds/nix-42090-3645301980/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/bin'



  Run Build Command(s):
  /nix/store/h1q1rsljd2kf9s96g4nw05x9zfd0czac-ninja-1.13.2/bin/ninja -v

  [1/4]
  /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang++
  -g -flto=thin -arch arm64 -isysroot
  /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
  -mmacosx-version-min=14.0 -MD -MT CMakeFiles/boo.dir/main.cpp.o -MF
  CMakeFiles/boo.dir/main.cpp.o.d -o CMakeFiles/boo.dir/main.cpp.o -c
  /nix/var/nix/builds/nix-42090-3645301980/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/src/main.cpp

  [2/4]
  /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang++
  -g -flto=thin -arch arm64 -isysroot
  /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
  -mmacosx-version-min=14.0 -MD -MT CMakeFiles/foo.dir/foo.cpp.o -MF
  CMakeFiles/foo.dir/foo.cpp.o.d -o CMakeFiles/foo.dir/foo.cpp.o -c
  /nix/var/nix/builds/nix-42090-3645301980/source/build/ggml/src/CMakeFiles/_CMakeLTOTest-CXX/src/foo.cpp

  [3/4] : &&
  /nix/store/b92h2wiy5x4cnbhdsk03p5yb3dl7rz4c-cmake-4.1.2/bin/cmake -E rm -f
  libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a
  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
  libfoo.a &&
  /nix/store/b92h2wiy5x4cnbhdsk03p5yb3dl7rz4c-cmake-4.1.2/bin/cmake -E touch
  libfoo.a && :

  FAILED: [code=127] libfoo.a

  : && /nix/store/b92h2wiy5x4cnbhdsk03p5yb3dl7rz4c-cmake-4.1.2/bin/cmake -E
  rm -f libfoo.a && "CMAKE_CXX_COMPILER_AR-NOTFOUND" qc libfoo.a
  CMakeFiles/foo.dir/foo.cpp.o && "CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
  libfoo.a &&
  /nix/store/b92h2wiy5x4cnbhdsk03p5yb3dl7rz4c-cmake-4.1.2/bin/cmake -E touch
  libfoo.a && :

  sh: line 1: CMAKE_CXX_COMPILER_AR-NOTFOUND: command not found

  ninja: build stopped: subcommand failed.




[0m
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: arm64
-- GGML_SYSTEM_ARCH: ARM
-- Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES) 
-- Could NOT find OpenMP_CXX (missing: OpenMP_CXX_FLAGS OpenMP_CXX_LIB_NAMES) 
-- Could NOT find OpenMP (missing: OpenMP_C_FOUND OpenMP_CXX_FOUND) 
[33mCMake Warning at ggml/src/CMakeLists.txt:231 (message):
  OpenMP not found

[0m
-- Including CPU backend
-- Accelerate framework found
-- ARM detected
-- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E
-- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E - Failed
-- Checking for ARM features using flags:
-- Performing Test HAVE_DOTPROD
-- Performing Test HAVE_DOTPROD - Success
-- Performing Test HAVE_SVE
-- Performing Test HAVE_SVE - Failed
-- Performing Test HAVE_MATMUL_INT8
-- Performing Test HAVE_MATMUL_INT8 - Failed
-- Performing Test HAVE_FMA
-- Performing Test HAVE_FMA - Success
-- Performing Test HAVE_FP16_VECTOR_ARITHMETIC
-- Performing Test HAVE_FP16_VECTOR_ARITHMETIC - Success
-- Performing Test HAVE_SME
-- Performing Test HAVE_SME - Failed
-- Adding CPU backend variant ggml-cpu:  
-- Looking for dgemm_
-- Looking for dgemm_ - found
-- Found BLAS: /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Accelerate.framework
-- BLAS found, Libraries: /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Accelerate.framework
-- BLAS found, Includes: 
-- Including BLAS backend
-- Metal framework found
-- Including METAL backend
-- ggml version: 0.15.1
-- ggml commit:  unknown
-- CoreML framework found
-- SDL2_INCLUDE_DIRS = /nix/store/hr6yqrys7qhnz17zx5n4hmjs90dn3yrr-sdl2-compat-2.32.70-dev/include;/nix/store/hr6yqrys7qhnz17zx5n4hmjs90dn3yrr-sdl2-compat-2.32.70-dev/include/SDL2;/nix/store/hr6yqrys7qhnz17zx5n4hmjs90dn3yrr-sdl2-compat-2.32.70-dev/include/SDL2;/nix/store/hr6yqrys7qhnz17zx5n4hmjs90dn3yrr-sdl2-compat-2.32.70-dev/include/SDL2
-- SDL2_LIBRARIES    = SDL2::SDL2main;SDL2::SDL2
-- Configuring done (2.1s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /nix/var/nix/builds/nix-42090-3645301980/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j15
[1/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/hbm.cpp.o
[2/256] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o
[3/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-threading.cpp.o
[4/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml.cpp.o
[5/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/traits.cpp.o
[6/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/amx.cpp.o
[7/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.cpp.o
[8/256] Building C object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.c.o
[9/256] Building C object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/quants.c.o
[10/256] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml.c.o
[11/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-backend.cpp.o
[12/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/mmq.cpp.o
[13/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-opt.cpp.o
[14/256] Building C object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/arch/arm/quants.c.o
[15/256] Building C object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-compat.m.o
/nix/var/nix/builds/nix-42090-3645301980/source/src/coreml/whisper-compat.m:8:1: warning: category is implementing a method which will also be implemented by its primary class [-Wobjc-protocol-method-implementation]
    8 | - (void) predictionFromFeatures:(id<MLFeatureProvider>) input
      | ^
/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h:75:1: note: method 'predictionFromFeatures:completionHandler:' declared here
   75 | - (void)predictionFromFeatures:(id<MLFeatureProvider>)input
      | ^
/nix/var/nix/builds/nix-42090-3645301980/source/src/coreml/whisper-compat.m:20:1: warning: category is implementing a method which will also be implemented by its primary class [-Wobjc-protocol-method-implementation]
   20 | - (void) predictionFromFeatures:(id<MLFeatureProvider>) input
      | ^
/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreML.framework/Headers/MLModel.h:87:1: note: method 'predictionFromFeatures:options:completionHandler:' declared here
   87 | - (void)predictionFromFeatures:(id<MLFeatureProvider>)input
      | ^
2 warnings generated.
[16/256] Building C object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder-impl.m.o
[17/256] Building CXX object src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o
[18/256] Building CXX object examples/deprecation-warning/CMakeFiles/main.dir/deprecation-warning.cpp.o
[19/256] Building CXX object examples/CMakeFiles/common-sdl.dir/common-sdl.cpp.o
[20/256] Linking CXX shared library src/libwhisper.coreml.dylib
FAILED: [code=1] src/libwhisper.coreml.dylib 
: && /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang++ -O3 -DNDEBUG -arch arm64 -isysroot /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -dynamiclib -Wl,-headerpad_max_install_names -o src/libwhisper.coreml.dylib -install_name @rpath/libwhisper.coreml.dylib src/CMakeFiles/whisper.coreml.dir/coreml/whisper-compat.m.o src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder.mm.o src/CMakeFiles/whisper.coreml.dir/coreml/whisper-encoder-impl.m.o  -framework Foundation  -framework CoreML && :
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 44171 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
clang++: error: linker command failed with exit code 133 (use -v to see invocation)
[21/256] Linking CXX static library examples/libcommon-sdl.a
[22/256] Building CXX object examples/deprecation-warning/CMakeFiles/bench.dir/deprecation-warning.cpp.o
[23/256] Building CXX object examples/deprecation-warning/CMakeFiles/stream.dir/deprecation-warning.cpp.o
[24/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/vec.cpp.o
[25/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/ggml-backend-meta.cpp.o
[26/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/arch/arm/repack.cpp.o
[27/256] Building CXX object examples/deprecation-warning/CMakeFiles/command.dir/deprecation-warning.cpp.o
[28/256] Building CXX object ggml/src/CMakeFiles/ggml-base.dir/gguf.cpp.o
[29/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/binary-ops.cpp.o
[30/256] Building CXX object ggml/src/ggml-blas/CMakeFiles/ggml-blas.dir/ggml-blas.cpp.o
[31/256] Building C object ggml/src/CMakeFiles/ggml-base.dir/ggml-quants.c.o
[32/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/unary-ops.cpp.o
[33/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/repack.cpp.o
[34/256] Building CXX object ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ops.cpp.o
ninja: build stopped: subcommand failed.
```
### Additional context

I can only reproduce the build failue with `nix-shell`. When running `nix shell nixpkgs#whisper-cpp`, the build passes and I now have a shell with whisper avaliable.

The problem however occures when adding `whisper-cpp` to homr manager pakages, for example.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/xz0s8adll89vp28hxrq0h9rn2cbn5a02-nixpkgs/nixpkgs`

### Notify maintainers

@hughobrien @aviallon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544635
