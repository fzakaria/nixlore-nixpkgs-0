From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Mon, 13 Apr 2026 21:39:14 +0000
Message-ID: <506820.c4239805482@nixpkgs.nixlore.dev>
In-Reply-To: <506820@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#issuecomment-4239805482
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506820`
Commit: `a735cae567974fcc303e96c8e9317bb90b06458d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opensplatWithRocm

  :white_check_mark: 80 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- elfio
- llama-cpp-rocm
- llama-cpp-rocm.dev
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- rocmPackages.aotriton
- rocmPackages.aotriton.debug
- rocmPackages.aqlprofile
- rocmPackages.clr
- rocmPackages.clr.debug
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hsakmt (rocmPackages.rocm-runtime)
- rocmPackages.hsakmt.debug (rocmPackages.rocm-runtime.debug)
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
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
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
[6/23] Building CXX object CMakeFiles/opensplat.dir/cv_utils.cpp.o
[7/23] Building CXX object CMakeFiles/opensplat.dir/ssim.cpp.o
[8/23] Building CXX object CMakeFiles/opensplat.dir/project_gaussians.cpp.o
[9/23] Building CXX object CMakeFiles/opensplat.dir/spherical_harmonics.cpp.o
[10/23] Building CXX object CMakeFiles/opensplat.dir/kdtree_tensor.cpp.o
[11/23] Building CXX object CMakeFiles/opensplat.dir/point_io.cpp.o
[12/23] Building CXX object CMakeFiles/gsplat_cpu.dir/rasterizer/gsplat-cpu/gsplat_cpu.cpp.o
[13/23] Building CXX object CMakeFiles/opensplat.dir/colmap.cpp.o
[14/23] Building CXX object CMakeFiles/opensplat.dir/rasterize_gaussians.cpp.o
[15/23] Building CXX object CMakeFiles/opensplat.dir/tensor_math.cpp.o
[16/23] Building CXX object CMakeFiles/opensplat.dir/input_data.cpp.o
[17/23] Building CXX object CMakeFiles/opensplat.dir/opensfm.cpp.o
[18/23] Building CXX object CMakeFiles/opensplat.dir/nerfstudio.cpp.o
[19/23] Building CXX object CMakeFiles/opensplat.dir/opensplat.cpp.o
[20/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
Job completed: /build/bindings-gfx906-17a83c.o
Job completed: CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
ninja: build stopped: subcommand failed.</pre>
