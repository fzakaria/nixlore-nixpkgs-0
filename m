From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: 7.2.2 -> 7.2.3
Date: Tue, 05 May 2026 22:00:44 +0000
Message-ID: <516911.c4383470741@nixpkgs.nixlore.dev>
In-Reply-To: <516911@nixpkgs.nixlore.dev>
References: <516911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516911#issuecomment-4383470741
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516911`
Commit: `453624927bad514214f9c283c212b9a87331e908`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opensplatWithRocm

  :white_check_mark: 119 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- btop-rocm
- llama-cpp-rocm
- llama-cpp-rocm.dev
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python313Packages.amd-aiter
- python313Packages.amd-aiter.dist
- rocmPackages.amdsmi (python313Packages.amdsmi)
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python314Packages.amd-aiter
- python314Packages.amd-aiter.dist
- python314Packages.amdsmi
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- rocmPackages.aotriton
- rocmPackages.aotriton.debug
- rocmPackages.aqlprofile
- rocmPackages.ck4inductor
- rocmPackages.ck4inductor.dist
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocm-toolchain, rocmPackages.rocm-toolchain)
- rocmPackages.clr
- rocmPackages.clr.debug
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipblas
- rocmPackages.hipblas-common
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hsakmt (rocmPackages.rocm-runtime)
- rocmPackages.hsakmt.debug (rocmPackages.rocm-runtime.debug)
- rocmPackages.llvm.bintools
- rocmPackages.llvm.clang-unwrapped
- rocmPackages.llvm.clang-unwrapped.debug
- rocmPackages.llvm.clang-unwrapped.dev
- rocmPackages.llvm.clang-unwrapped.lib
- rocmPackages.llvm.clang-unwrapped.python
- rocmPackages.llvm.lld
- rocmPackages.llvm.lld.dev
- rocmPackages.llvm.lld.lib
- rocmPackages.llvm.llvm
- rocmPackages.llvm.llvm.dev
- rocmPackages.llvm.llvm.lib
- rocmPackages.llvm.llvm.python
- rocmPackages.openmp (rocmPackages.llvm.openmp)
- rocmPackages.openmp.dev (rocmPackages.llvm.openmp.dev)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv)
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man)
- rocmPackages.mscclpp
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocblas.benchmark
- rocmPackages.rocblas.test
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-bandwidth-test
- rocmPackages.rocm-cmake
- rocmPackages.rocm-comgr
- rocmPackages.rocm-core
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-docs-core
- rocmPackages.rocm-docs-core.dist
- rocmPackages.rocm-smi
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprof-compute-viewer
- rocmPackages.rocprof-trace-decoder
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocprofiler-sdk.dev
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.tensile
- rocmPackages.tensile.dist
- stable-diffusion-cpp-rocm
- stable-diffusion-cpp-rocm.dev
- zluda

---

Error logs: `x86_64-linux`

opensplatWithRocm
<pre>  455 |                     c10::hip::HIPCachingAllocator::emptyCache();
      |                               ^~~~~~~~~~~~~~~~~~~
[6/23] Building CXX object CMakeFiles/opensplat.dir/spherical_harmonics.cpp.o
[7/23] Building CXX object CMakeFiles/opensplat.dir/project_gaussians.cpp.o
[8/23] Building CXX object CMakeFiles/opensplat.dir/kdtree_tensor.cpp.o
[9/23] Building CXX object CMakeFiles/opensplat.dir/ssim.cpp.o
[10/23] Building CXX object CMakeFiles/opensplat.dir/rasterize_gaussians.cpp.o
[11/23] Building CXX object CMakeFiles/opensplat.dir/cv_utils.cpp.o
[12/23] Building CXX object CMakeFiles/opensplat.dir/point_io.cpp.o
[13/23] Building CXX object CMakeFiles/gsplat_cpu.dir/rasterizer/gsplat-cpu/gsplat_cpu.cpp.o
[14/23] Building CXX object CMakeFiles/opensplat.dir/colmap.cpp.o
[15/23] Building CXX object CMakeFiles/opensplat.dir/tensor_math.cpp.o
[16/23] Building CXX object CMakeFiles/opensplat.dir/input_data.cpp.o
[17/23] Building CXX object CMakeFiles/opensplat.dir/opensfm.cpp.o
[18/23] Building CXX object CMakeFiles/opensplat.dir/nerfstudio.cpp.o
[19/23] Building CXX object CMakeFiles/opensplat.dir/opensplat.cpp.o
[20/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
Job completed: /build/bindings-gfx906-44bf28.o
Job completed: CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
ninja: build stopped: subcommand failed.</pre>
