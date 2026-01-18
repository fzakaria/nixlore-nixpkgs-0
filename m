From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama 0.14.1
Date: Sun, 18 Jan 2026 10:42:04 +0000
Message-ID: <481278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481278
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build ollama 0.14.1

### Can Hydra reproduce this build failure?

No, Hydra build was successful on 2026-01-18 18:41:08

### Link to Hydra build job

https://hydra.nixos.org/build/319485073#tabs-summary

### Relevant log output
```console
Sourcing setup-cuda-hook
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Using versionCheckHook
source: sourcing removeStubsFromRunpathHook.bash (hostOffset=0) (targetOffset=1)
source: added removeStubsFromRunpathHookRegistration to prePhases
Sourcing fix-elf-files.sh
Running phase: removeStubsFromRunpathHookRegistration
@nix { "action": "setPhase", "phase": "removeStubsFromRunpathHookRegistration" }
removeStubsFromRunpathHookRegistration: discovered 'autoFixElfFiles addDriverRunpath' in postFixupHooks; this hook should be unnecessary when linking against stub files!
removeStubsFromRunpathHookRegistration: added removeStubsFromRunpath to postFixupHooks
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4adnigdx75v2mzm38d9gaphn7pm5zcif-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Executing setupCUDAToolkitCompilers
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/1l61slljfqkkjnrm5jdk8ah5vh2x0k9w-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/1l61slljfqkkjnrm5jdk8ah5vh2x0k9w-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Warning: ccache not found - consider installing it for faster compilation or disable this warning with GGML_CCACHE=OFF
-- CMAKE_SYSTEM_PROCESSOR: x86_64
-- GGML_SYSTEM_ARCH: x86
-- Including CPU backend
-- x86 detected
-- Adding CPU backend variant ggml-cpu-x64:  
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sse42: -msse4.2 GGML_SSE42
-- x86 detected
-- Adding CPU backend variant ggml-cpu-sandybridge: -msse4.2;-mavx GGML_SSE42;GGML_AVX
-- x86 detected
-- Adding CPU backend variant ggml-cpu-haswell: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2 GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2
-- x86 detected
-- Adding CPU backend variant ggml-cpu-skylakex: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512
-- x86 detected
-- Adding CPU backend variant ggml-cpu-icelake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavx512f;-mavx512cd;-mavx512vl;-mavx512dq;-mavx512bw;-mavx512vbmi;-mavx512vnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX512;GGML_AVX512_VBMI;GGML_AVX512_VNNI
-- x86 detected
-- Adding CPU backend variant ggml-cpu-alderlake: -msse4.2;-mf16c;-mfma;-mbmi2;-mavx;-mavx2;-mavxvnni GGML_SSE42;GGML_F16C;GGML_FMA;GGML_BMI2;GGML_AVX;GGML_AVX2;GGML_AVX_VNNI
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - /nix/store/al5pjd77g5gi541gz5536k1wd8kxg65c-cuda12.8-cuda_nvcc-12.8.93/bin/nvcc
-- Looking for a CUDA host compiler - /nix/store/1l61slljfqkkjnrm5jdk8ah5vh2x0k9w-gcc-wrapper-14.3.0/bin/c++
-- Found CUDAToolkit: /nix/store/al5pjd77g5gi541gz5536k1wd8kxg65c-cuda12.8-cuda_nvcc-12.8.93/include;/nix/store/ccpwi0bh3wd0c1cjc3jkvjyh5n76cs0m-cuda12.8-libcublas-12.8.4.1-include/include (found version "12.8.93")
-- CUDA Toolkit found
-- Using CUDA architectures: 75;80;86;89;90;100;120
-- The CUDA compiler identification is NVIDIA 12.8.93 with host compiler GNU 14.3.0
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/al5pjd77g5gi541gz5536k1wd8kxg65c-cuda12.8-cuda_nvcc-12.8.93/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- Looking for a HIP compiler
-- Looking for a HIP compiler - NOTFOUND
-- Could NOT find Vulkan (missing: Vulkan_LIBRARY Vulkan_INCLUDE_DIR) (found version "")
-- Configuring done (4.6s)
-- Generating done (0.1s)
-- Build files have been written to: /build/source/build
[  1%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml.c.o[0m
[  2%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  2%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml.cpp.o[0m
[  2%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  2%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-alloc.c.o[0m
[  2%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  3%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-backend.cpp.o[0m
[  3%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  3%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-opt.cpp.o[0m
[  4%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  5%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-threading.cpp.o[0m
[  6%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  6%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/ggml-quants.c.o[0m
[  6%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/mem_hip.cpp.o[0m
[  6%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake-feats.dir/ggml-cpu/arch/x86/cpu-feats.cpp.o[0m
[  7%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/mem_nvml.cpp.o[0m
[  7%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/mem_dxgi_pdh.cpp.o[0m
[  7%] Built target ggml-cpu-x64-feats
[  8%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-base.dir/gguf.cpp.o[0m
[  8%] Built target ggml-cpu-sse42-feats
[  8%] Built target ggml-cpu-sandybridge-feats
[  8%] Built target ggml-cpu-haswell-feats
[  8%] Built target ggml-cpu-icelake-feats
[  8%] Built target ggml-cpu-skylakex-feats
[  8%] Built target ggml-cpu-alderlake-feats
[  8%] [1m[32mLinking CXX shared library ../../../../../lib/ollama/libggml-base.so[0m
[  8%] Built target ggml-base
[  8%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ggml-cpu.c.o[0m
[  9%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 10%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 10%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 10%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 11%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 11%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 11%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 11%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 11%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 11%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 12%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/repack.cpp.o[0m
[ 12%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ggml-cpu.c.o[0m
[ 13%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/repack.cpp.o[0m
[ 13%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/repack.cpp.o[0m
[ 13%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/acc.cu.o[0m
[ 14%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/hbm.cpp.o[0m
[ 14%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/hbm.cpp.o[0m
[ 14%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/repack.cpp.o[0m
[ 15%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/quants.c.o[0m
[ 15%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/quants.c.o[0m
[ 16%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/traits.cpp.o[0m
[ 16%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/traits.cpp.o[0m
[ 17%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/repack.cpp.o[0m
[ 17%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/hbm.cpp.o[0m
[ 18%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/quants.c.o[0m
[ 19%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 19%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/traits.cpp.o[0m
[ 19%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/hbm.cpp.o[0m
[ 19%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/quants.c.o[0m
[ 20%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ggml-cpu.cpp.o[0m
[ 21%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/hbm.cpp.o[0m
[ 21%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/quants.c.o[0m
[ 21%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 21%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 22%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 22%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/repack.cpp.o[0m
[ 22%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/repack.cpp.o[0m
[ 22%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 22%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 23%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 24%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 24%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 24%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/vec.cpp.o[0m
[ 24%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/traits.cpp.o[0m
[ 25%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/traits.cpp.o[0m
[ 25%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 26%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/vec.cpp.o[0m
[ 27%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 27%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 27%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/ops.cpp.o[0m
[ 27%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 28%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 28%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 28%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/ops.cpp.o[0m
[ 28%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 29%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/vec.cpp.o[0m
[ 30%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 30%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 31%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 31%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 31%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 32%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 33%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sse42.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 33%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/ops.cpp.o[0m
[ 33%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-x64.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 34%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 35%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 35%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/hbm.cpp.o[0m
[ 35%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 35%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/vec.cpp.o[0m
[ 36%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/quants.c.o[0m
[ 36%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 37%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/hbm.cpp.o[0m
[ 37%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/quants.c.o[0m
[ 38%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/ops.cpp.o[0m
[ 38%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/traits.cpp.o[0m
[ 39%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 39%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 39%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 39%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 40%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 41%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/vec.cpp.o[0m
[ 41%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/traits.cpp.o[0m
[ 41%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 41%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/vec.cpp.o[0m
[ 41%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/ops.cpp.o[0m
[ 41%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-sandybridge.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 42%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/ops.cpp.o[0m
[ 42%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 43%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/amx/amx.cpp.o[0m
[ 43%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 43%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 44%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 44%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-skylakex.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 44%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/amx/mmq.cpp.o[0m
[ 45%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-icelake.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 46%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/add-id.cu.o[0m
[ 46%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/arange.cu.o[0m
[ 46%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/argmax.cu.o[0m
[ 46%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-sse42.so[0m
[ 46%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/binary-ops.cpp.o[0m
[ 46%] Built target ggml-cpu-sse42
[ 47%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/argsort.cu.o[0m
[ 48%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/unary-ops.cpp.o[0m
[ 48%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-x64.so[0m
[ 48%] Built target ggml-cpu-x64
[ 48%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/vec.cpp.o[0m
[ 49%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/ops.cpp.o[0m
[ 49%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/llamafile/sgemm.cpp.o[0m
[ 49%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 50%] [32mBuilding C object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/arch/x86/quants.c.o[0m
[ 51%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-alderlake.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 52%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-sandybridge.so[0m
[ 52%] [32mBuilding CXX object ml/backend/ggml/ggml/src/CMakeFiles/ggml-cpu-haswell.dir/ggml-cpu/arch/x86/repack.cpp.o[0m
[ 52%] Built target ggml-cpu-sandybridge
[ 52%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/binbcast.cu.o[0m
[ 53%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/clamp.cu.o[0m
[ 53%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/concat.cu.o[0m
[ 53%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv-transpose-1d.cu.o[0m
[ 54%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv2d-dw.cu.o[0m
[ 54%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-skylakex.so[0m
[ 54%] Built target ggml-cpu-skylakex
[ 54%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv2d-transpose.cu.o[0m
[ 54%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv2d.cu.o[0m
[ 55%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/convert.cu.o[0m
[ 55%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/count-equal.cu.o[0m
[ 56%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-haswell.so[0m
[ 56%] Built target ggml-cpu-haswell
[ 57%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cpy.cu.o[0m
[ 57%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-icelake.so[0m
[ 57%] Built target ggml-cpu-icelake
[ 57%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cross-entropy-loss.cu.o[0m
[ 57%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cumsum.cu.o[0m
[ 58%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/diag.cu.o[0m
[ 58%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/diagmask.cu.o[0m
[ 58%] [1m[32mLinking CXX shared module ../../../../../lib/ollama/libggml-cpu-alderlake.so[0m
[ 58%] Built target ggml-cpu-alderlake
[ 59%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn-tile.cu.o[0m
[ 59%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn-wmma-f16.cu.o[0m
[ 59%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn.cu.o[0m
[ 60%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fill.cu.o[0m
[ 60%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/getrows.cu.o[0m
[ 61%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/ggml-cuda.cu.o[0m
[ 61%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/gla.cu.o[0m
[ 61%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/im2col.cu.o[0m
[ 62%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/mean.cu.o[0m
[ 62%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/mmf.cu.o[0m
[ 62%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/mmid.cu.o[0m
[ 63%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/mmq.cu.o[0m
[ 63%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/mmvf.cu.o[0m
[ 64%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/mmvq.cu.o[0m
[ 64%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/norm.cu.o[0m
[ 64%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/opt-step-adamw.cu.o[0m
[ 65%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/opt-step-sgd.cu.o[0m
[ 65%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/out-prod.cu.o[0m
[ 66%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/pad.cu.o[0m
[ 66%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/pad_reflect_1d.cu.o[0m
[ 66%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/pool2d.cu.o[0m
[ 67%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/quantize.cu.o[0m
[ 67%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/roll.cu.o[0m
[ 67%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/rope.cu.o[0m
[ 68%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/scale.cu.o[0m
[ 68%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/set-rows.cu.o[0m
[ 69%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/set.cu.o[0m
[ 69%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/softcap.cu.o[0m
[ 69%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/softmax.cu.o[0m
[ 70%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/solve_tri.cu.o[0m
[ 70%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/ssm-conv.cu.o[0m
[ 71%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/ssm-scan.cu.o[0m
[ 71%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/sum.cu.o[0m
[ 71%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/sumrows.cu.o[0m
[ 72%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/topk-moe.cu.o[0m
[ 72%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/tri.cu.o[0m
[ 72%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/tsembd.cu.o[0m
[ 73%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/unary.cu.o[0m
[ 73%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/upscale.cu.o[0m
[ 74%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/wkv.cu.o[0m
[ 74%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq112-dv112.cu.o[0m
[ 74%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq128-dv128.cu.o[0m
[ 75%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq256-dv256.cu.o[0m
[ 75%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq40-dv40.cu.o[0m
[ 76%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq576-dv512.cu.o[0m
[ 76%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq64-dv64.cu.o[0m
[ 76%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq72-dv72.cu.o[0m
[ 77%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq80-dv80.cu.o[0m
[ 77%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-tile-instance-dkq96-dv96.cu.o[0m
[ 77%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_1-ncols2_16.cu.o[0m
[ 78%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_1-ncols2_8.cu.o[0m
[ 78%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_16-ncols2_1.cu.o[0m
[ 79%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_16-ncols2_2.cu.o[0m
[ 79%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_16-ncols2_4.cu.o[0m
[ 79%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_2-ncols2_16.cu.o[0m
[ 80%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_2-ncols2_4.cu.o[0m
[ 80%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_2-ncols2_8.cu.o[0m
[ 81%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_32-ncols2_1.cu.o[0m
[ 81%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_32-ncols2_2.cu.o[0m
[ 81%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_4-ncols2_16.cu.o[0m
[ 82%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_4-ncols2_2.cu.o[0m
[ 82%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_4-ncols2_4.cu.o[0m
[ 83%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_4-ncols2_8.cu.o[0m
[ 83%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_64-ncols2_1.cu.o[0m
[ 83%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_8-ncols2_1.cu.o[0m
[ 84%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_8-ncols2_2.cu.o[0m
[ 84%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_8-ncols2_4.cu.o[0m
[ 84%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-mma-f16-instance-ncols1_8-ncols2_8.cu.o[0m
[ 85%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq1_s.cu.o[0m
[ 85%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq2_s.cu.o[0m
[ 86%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq2_xs.cu.o[0m
[ 86%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq2_xxs.cu.o[0m
[ 86%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq3_s.cu.o[0m
[ 87%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq3_xxs.cu.o[0m
[ 87%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq4_nl.cu.o[0m
[ 88%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-iq4_xs.cu.o[0m
[ 88%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-mxfp4.cu.o[0m
[ 88%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q2_k.cu.o[0m
[ 89%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q3_k.cu.o[0m
[ 89%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q4_0.cu.o[0m
[ 89%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q4_1.cu.o[0m
[ 90%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q4_k.cu.o[0m
[ 90%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q5_0.cu.o[0m
[ 91%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q5_1.cu.o[0m
[ 91%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q5_k.cu.o[0m
[ 91%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q6_k.cu.o[0m
[ 92%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmq-instance-q8_0.cu.o[0m
[ 92%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_1.cu.o[0m
[ 93%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_10.cu.o[0m
[ 93%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_11.cu.o[0m
[ 93%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_12.cu.o[0m
[ 94%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_13.cu.o[0m
[ 94%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_14.cu.o[0m
[ 94%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_15.cu.o[0m
[ 95%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_16.cu.o[0m
[ 95%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_2.cu.o[0m
[ 96%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_3.cu.o[0m
[ 96%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_4.cu.o[0m
[ 96%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_5.cu.o[0m
[ 97%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_6.cu.o[0m
[ 97%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_7.cu.o[0m
[ 98%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_8.cu.o[0m
[ 98%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/mmf-instance-ncols_9.cu.o[0m
[ 98%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-vec-instance-q4_0-q4_0.cu.o[0m
[ 99%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-vec-instance-q8_0-q8_0.cu.o[0m
[ 99%] [32mBuilding CUDA object ml/backend/ggml/ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/template-instances/fattn-vec-instance-f16-f16.cu.o[0m
[100%] [1m[32mLinking CUDA shared module ../../../../../../lib/ollama/libggml-cuda.so[0m
[100%] Built target ggml-cuda
Building subPackage .
Building subPackage ./anthropic
Building subPackage ./api
Building subPackage ./auth
Building subPackage ./cmd
Building subPackage ./cmd/bench
Building subPackage ./cmd/runner
Building subPackage ./convert
Building subPackage ./convert/sentencepiece
Building subPackage ./discover
Building subPackage ./envconfig
Building subPackage ./format
Building subPackage ./fs
Building subPackage ./fs/ggml
Building subPackage ./fs/gguf
Building subPackage ./fs/util/bufioutil
Building subPackage ./harmony
Building subPackage ./integration
package github.com/ollama/ollama/integration: build constraints exclude all Go files in /build/source/integration
Building subPackage ./internal/orderedmap
Building subPackage ./kvcache
Building subPackage ./llama
Building subPackage ./llama/llama.cpp/common
Building subPackage ./llama/llama.cpp/src
Building subPackage ./llama/llama.cpp/src/models
Building subPackage ./llama/llama.cpp/tools/mtmd
Building subPackage ./llama/llama.cpp/tools/mtmd/models
Building subPackage ./llm
Building subPackage ./logutil
Building subPackage ./middleware
Building subPackage ./ml
Building subPackage ./ml/backend
Building subPackage ./ml/backend/ggml
Building subPackage ./ml/backend/ggml/ggml/src
Building subPackage ./ml/backend/ggml/ggml/src/ggml-blas
package github.com/ollama/ollama/ml/backend/ggml/ggml/src/ggml-blas: build constraints exclude all Go files in /build/source/ml/backend/ggml/ggml/src/ggml-blas
Building subPackage ./ml/backend/ggml/ggml/src/ggml-cpu
Building subPackage ./ml/backend/ggml/ggml/src/ggml-cpu/arch/arm
package github.com/ollama/ollama/ml/backend/ggml/ggml/src/ggml-cpu/arch/arm: build constraints exclude all Go files in /build/source/ml/backend/ggml/ggml/src/ggml-cpu/arch/arm
Building subPackage ./ml/backend/ggml/ggml/src/ggml-cpu/arch/x86
Building subPackage ./ml/backend/ggml/ggml/src/ggml-cpu/llamafile
Building subPackage ./ml/backend/ggml/ggml/src/ggml-metal
package github.com/ollama/ollama/ml/backend/ggml/ggml/src/ggml-metal: build constraints exclude all Go files in /build/source/ml/backend/ggml/ggml/src/ggml-metal
Building subPackage ./ml/nn
Building subPackage ./ml/nn/pooling
Building subPackage ./ml/nn/rope
Building subPackage ./model
Building subPackage ./model/imageproc
Building subPackage ./model/input
Building subPackage ./model/models
Building subPackage ./model/models/bert
Building subPackage ./model/models/deepseek2
Building subPackage ./model/models/deepseekocr
Building subPackage ./model/models/gemma2
Building subPackage ./model/models/gemma3
Building subPackage ./model/models/gemma3n
Building subPackage ./model/models/gptoss
Building subPackage ./model/models/llama
Building subPackage ./model/models/llama4
Building subPackage ./model/models/mistral3
Building subPackage ./model/models/mllama
Building subPackage ./model/models/nomicbert
Building subPackage ./model/models/olmo3
Building subPackage ./model/models/qwen2
Building subPackage ./model/models/qwen25vl
Building subPackage ./model/models/qwen3
Building subPackage ./model/models/qwen3vl
Building subPackage ./model/parsers
Building subPackage ./model/renderers
Building subPackage ./openai
Building subPackage ./parser
Building subPackage ./progress
Building subPackage ./readline
Building subPackage ./runner
Building subPackage ./runner/common
Building subPackage ./runner/llamarunner
Building subPackage ./runner/ollamarunner
Building subPackage ./sample
Building subPackage ./server
Building subPackage ./server/internal/cache/blob
Building subPackage ./server/internal/client/ollama
Building subPackage ./server/internal/internal/backoff
Building subPackage ./server/internal/internal/names
Building subPackage ./server/internal/internal/stringsx
Building subPackage ./server/internal/internal/syncs
Building subPackage ./server/internal/manifest
Building subPackage ./server/internal/registry
Building subPackage ./server/internal/testutil
Building subPackage ./template
Building subPackage ./thinking
Building subPackage ./tools
Building subPackage ./types/errtypes
Building subPackage ./types/model
Building subPackage ./types/syncmap
Building subPackage ./version
Building subPackage ./x/agent
Building subPackage ./x/cmd
Building subPackage ./x/imagegen
Building subPackage ./x/imagegen/api
Building subPackage ./x/imagegen/cache
package github.com/ollama/ollama/x/imagegen/cache: build constraints exclude all Go files in /build/source/x/imagegen/cache
Building subPackage ./x/imagegen/client
Building subPackage ./x/imagegen/cmd/engine
package github.com/ollama/ollama/x/imagegen/cmd/engine: build constraints exclude all Go files in /build/source/x/imagegen/cmd/engine
Building subPackage ./x/imagegen/mlx
package github.com/ollama/ollama/x/imagegen/mlx: build constraints exclude all Go files in /build/source/x/imagegen/mlx
Building subPackage ./x/imagegen/models/gemma3
package github.com/ollama/ollama/x/imagegen/models/gemma3: build constraints exclude all Go files in /build/source/x/imagegen/models/gemma3
Building subPackage ./x/imagegen/models/gpt_oss
package github.com/ollama/ollama/x/imagegen/models/gpt_oss: build constraints exclude all Go files in /build/source/x/imagegen/models/gpt_oss
Building subPackage ./x/imagegen/models/llama
package github.com/ollama/ollama/x/imagegen/models/llama: build constraints exclude all Go files in /build/source/x/imagegen/models/llama
Building subPackage ./x/imagegen/models/qwen_image
package github.com/ollama/ollama/x/imagegen/models/qwen_image: build constraints exclude all Go files in /build/source/x/imagegen/models/qwen_image
Building subPackage ./x/imagegen/models/qwen_image_edit
package github.com/ollama/ollama/x/imagegen/models/qwen_image_edit: build constraints exclude all Go files in /build/source/x/imagegen/models/qwen_image_edit
Building subPackage ./x/imagegen/models/zimage
package github.com/ollama/ollama/x/imagegen/models/zimage: build constraints exclude all Go files in /build/source/x/imagegen/models/zimage
Building subPackage ./x/imagegen/nn
package github.com/ollama/ollama/x/imagegen/nn: build constraints exclude all Go files in /build/source/x/imagegen/nn
Building subPackage ./x/imagegen/runner
Building subPackage ./x/imagegen/safetensors
Building subPackage ./x/imagegen/tokenizer
package github.com/ollama/ollama/x/imagegen/tokenizer: build constraints exclude all Go files in /build/source/x/imagegen/tokenizer
Building subPackage ./x/imagegen/transfer
Building subPackage ./x/kvcache
Building subPackage ./x/ml
Building subPackage ./x/ml/backend
Building subPackage ./x/ml/backend/mlx
package github.com/ollama/ollama/x/ml/backend/mlx: build constraints exclude all Go files in /build/source/x/ml/backend/mlx
Building subPackage ./x/ml/nn
Building subPackage ./x/ml/nn/pooling
Building subPackage ./x/ml/nn/rope
Building subPackage ./x/model
Building subPackage ./x/model/input
Building subPackage ./x/model/models
Building subPackage ./x/model/models/gemma3
package github.com/ollama/ollama/x/model/models/gemma3: build constraints exclude all Go files in /build/source/x/model/models/gemma3
Building subPackage ./x/tools
buildPhase completed in 12 minutes 29 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
ok  	github.com/ollama/ollama/anthropic	0.002s
ok  	github.com/ollama/ollama/api	0.007s
ok  	github.com/ollama/ollama/cmd	0.012s
ok  	github.com/ollama/ollama/cmd/bench	33.259s
ok  	github.com/ollama/ollama/convert	0.007s
ok  	github.com/ollama/ollama/discover	0.003s
ok  	github.com/ollama/ollama/envconfig	0.003s
ok  	github.com/ollama/ollama/format	0.001s
ok  	github.com/ollama/ollama/fs/ggml	0.003s
ok  	github.com/ollama/ollama/fs/gguf	0.003s
ok  	github.com/ollama/ollama/fs/util/bufioutil	0.001s
ok  	github.com/ollama/ollama/harmony	0.002s
# github.com/ollama/ollama/integration
package github.com/ollama/ollama/integration: build constraints exclude all Go files in /build/source/integration
FAIL	github.com/ollama/ollama/integration [setup failed]
FAIL
ok  	github.com/ollama/ollama/internal/orderedmap	0.001s
ok  	github.com/ollama/ollama/kvcache	0.002s
ok  	github.com/ollama/ollama/llama	0.002s
ok  	github.com/ollama/ollama/llm	0.003s
ok  	github.com/ollama/ollama/middleware	0.006s
ok  	github.com/ollama/ollama/ml/backend/ggml	0.022s
ok  	github.com/ollama/ollama/ml/nn/pooling	0.010s
ok  	github.com/ollama/ollama/model	0.114s
ok  	github.com/ollama/ollama/model/imageproc	0.013s
ok  	github.com/ollama/ollama/model/models/llama4	0.006s
ok  	github.com/ollama/ollama/model/models/mllama	0.217s
ok  	github.com/ollama/ollama/model/parsers	0.006s
ok  	github.com/ollama/ollama/model/renderers	0.003s
ok  	github.com/ollama/ollama/openai	0.003s
ok  	github.com/ollama/ollama/parser	0.004s
ok  	github.com/ollama/ollama/runner/common	0.002s
ok  	github.com/ollama/ollama/runner/llamarunner	0.002s
ok  	github.com/ollama/ollama/runner/ollamarunner	0.002s
ok  	github.com/ollama/ollama/sample	0.099s
ok  	github.com/ollama/ollama/server	1.027s
ok  	github.com/ollama/ollama/server/internal/cache/blob	0.008s
ok  	github.com/ollama/ollama/server/internal/client/ollama	0.129s
?   	github.com/ollama/ollama/server/internal/internal/backoff	[no test files]
ok  	github.com/ollama/ollama/server/internal/internal/names	0.001s
ok  	github.com/ollama/ollama/server/internal/internal/stringsx	0.002s
?   	github.com/ollama/ollama/server/internal/internal/syncs	[no test files]
ok  	github.com/ollama/ollama/server/internal/registry	0.010s
ok  	github.com/ollama/ollama/template	0.358s
ok  	github.com/ollama/ollama/thinking	0.001s
ok  	github.com/ollama/ollama/tools	0.003s
ok  	github.com/ollama/ollama/types/model	0.002s
ok  	github.com/ollama/ollama/x/agent	0.001s
ok  	github.com/ollama/ollama/x/cmd	0.002s
ok  	github.com/ollama/ollama/x/imagegen	0.002s
# github.com/ollama/ollama/x/imagegen/mlx
package github.com/ollama/ollama/x/imagegen/mlx: build constraints exclude all Go files in /build/source/x/imagegen/mlx
FAIL	github.com/ollama/ollama/x/imagegen/mlx [setup failed]
FAIL
# github.com/ollama/ollama/x/imagegen/models/qwen_image
package github.com/ollama/ollama/x/imagegen/models/qwen_image: build constraints exclude all Go files in /build/source/x/imagegen/models/qwen_image
FAIL	github.com/ollama/ollama/x/imagegen/models/qwen_image [setup failed]
FAIL
# github.com/ollama/ollama/x/imagegen/models/qwen_image_edit
package github.com/ollama/ollama/x/imagegen/models/qwen_image_edit: build constraints exclude all Go files in /build/source/x/imagegen/models/qwen_image_edit
FAIL	github.com/ollama/ollama/x/imagegen/models/qwen_image_edit [setup failed]
FAIL
# github.com/ollama/ollama/x/imagegen/nn
package github.com/ollama/ollama/x/imagegen/nn: build constraints exclude all Go files in /build/source/x/imagegen/nn
FAIL	github.com/ollama/ollama/x/imagegen/nn [setup failed]
FAIL
?   	github.com/ollama/ollama/x/imagegen/safetensors	[no test files]
# github.com/ollama/ollama/x/imagegen/tokenizer
package github.com/ollama/ollama/x/imagegen/tokenizer: build constraints exclude all Go files in /build/source/x/imagegen/tokenizer
FAIL	github.com/ollama/ollama/x/imagegen/tokenizer [setup failed]
FAIL
--- FAIL: TestThroughput (0.97s)
    transfer_test.go:1729: Download: 6.72 MB/s (5242880 bytes in 744.090652ms)
    transfer_test.go:1762: Upload: 22.82 MB/s (5242880 bytes in 219.109335ms)
    transfer_test.go:1767: Download throughput unexpectedly low: 6.72 MB/s
    transfer_test.go:1775: Warning: total time 963.199987ms exceeds 500ms target
FAIL
FAIL	github.com/ollama/ollama/x/imagegen/transfer	3.248s
FAIL
```
### Additional context

I tried building ollama twice in a row, each time failing.
```
⋉ speedtest-go 

    speedtest-go v1.7.10 (git-dev) @showwin

✓ ISP: <IP address> (EDPNET Belgium) 
✓ Found 20 Public Servers

✓ Test Server: [54889] 0.96km Brussels (Belgium) by Behostings - Cloud Services Provider
✓ Latency: 3.386801ms Jitter: 315.503µs Min: 2.806189ms Max: 3.99349ms
✓ Packet Loss Analyzer: Running in background (<= 30 Secs)
✓ Download: 141.96 Mbps (Used: 182.10MB) (Latency: 25ms Jitter: 63ms Min: 2ms Max: 215ms)
✓ Upload: 47.70 Mbps (Used: 66.86MB) (Latency: 58ms Jitter: 23ms Min: 18ms Max: 101ms)
✓ Packet Loss: 0.00% (Sent: 283/Dup: 0/Max: 282)
```
### System metadata
```
⋉ nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/0.1' into the Git cache...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0-cachyos, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/rcmh3pyadyy2rrv2xalgw9pcbfnw06j7-source`
```
### Notify maintainers

@abysssol
@dit7ya
@prusnak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481278
