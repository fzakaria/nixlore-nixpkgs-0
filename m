From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama
Date: Wed, 19 Nov 2025 09:10:01 +0000
Message-ID: <463131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463131
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Unable to build `ollama` on aarch64 based nix-darwin system using unstable 25.11.

Unfortunately hydra search seems to be overloaded and returning 500 errors, so I can't search to see if hydra is also failing the build.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a4h0pjalbp1sw1vi505cvgsv047xady6-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
-- The C compiler identification is Clang 21.1.2
-- The CXX compiler identification is Clang 21.1.2
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: arm64
-- GGML_SYSTEM_ARCH: ARM
-- Including CPU backend
-- ARM detected
-- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E
-- Performing Test GGML_COMPILER_SUPPORTS_FP16_FORMAT_I3E - Failed
-- ARM feature DOTPROD enabled
-- ARM feature FMA enabled
-- ARM feature FP16_VECTOR_ARITHMETIC enabled
-- Adding CPU backend variant ggml-cpu:  
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - NOTFOUND
-- Looking for a HIP compiler
-- Looking for a HIP compiler - NOTFOUND
-- Could NOT find Vulkan (missing: Vulkan_LIBRARY Vulkan_INCLUDE_DIR) (found version "")
-- Configuring done (13.6s)
-- Generating done (0.0s)
-- Build files have been written to: /nix/var/nix/builds/nix-58092-770572142/source/build
[ 21%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-opt.cpp.o[0m
[ 25%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml.cpp.o[0m
[ 25%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml.c.o[0m
[ 25%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-threading.cpp.o[0m
[ 25%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/mem_dxgi_pdh.cpp.o[0m
[ 25%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/mem_hip.cpp.o[0m
[ 25%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-quants.c.o[0m
[ 32%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/mem_nvml.cpp.o[0m
[ 32%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o[0m
[ 35%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-backend.cpp.o[0m
[ 39%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/gguf.cpp.o[0m
[ 42%] [1m[32mLinking CXX shared library ../../../../../lib/ollama/libggml-base.dylib[0m
[ 42%] Built target ggml-base
[ 46%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 57%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/traits.cpp.o[0m
[ 60%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 60%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/repack.cpp.o[0m
[ 60%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 71%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/hbm.cpp.o[0m
[ 78%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 75%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 78%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/vec.cpp.o[0m
[ 78%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 85%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/ops.cpp.o[0m
[ 85%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/quants.c.o[0m
[ 89%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 92%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/arch/arm/quants.c.o[0m
[ 96%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu.dir/ggml-cpu/arch/arm/repack.cpp.o[0m
[100%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu.so[0m
[100%] Built target ggml-cpu
Building subPackage .
Building subPackage ./api
Building subPackage ./app/assets
Building subPackage ./app/auth
Building subPackage ./app/cmd/app
app/ui/app.go:15:12: pattern app/dist: no matching files found
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source`

### Notify maintainers

@abysssol @dit7ya @prusnak 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463131
