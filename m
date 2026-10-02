From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.clr: do not define __noinline__ for host compilers
Date: Fri, 02 Oct 2026 08:34:57 +0000
Message-ID: <568812.c5948292650@nixpkgs.nixlore.dev>
In-Reply-To: <568812@nixpkgs.nixlore.dev>
References: <568812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568812#issuecomment-5948292650
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568812`
Commit: `5f9f43a297c6666f8e9c0e1ae3f4b75730e5df0e`

---
### `x86_64-linux`

  ❌ 17 packages failed to build:

- rocmPackages.hipblas
- ollama-rocm
- rocmPackages.rocsolver
- stable-diffusion-cpp-rocm
- voxtype-hip
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.migraphx
- zluda
- rocmPackages.hipsolver
- llama-cpp-rocm
- magma (magma-hip)
- python313Packages.amd-aiter
- python314Packages.amd-aiter
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- python314Packages.torchWithRocm
- opensplatWithRocm
- python313Packages.torchWithRocm

  ✅ 36 packages built:

- adaptivecpp
- rocmPackages.clr
- rocmPackages.hiprand
- rocmPackages.hipfft
- adaptivecppWithCuda
- rocmPackages.hipblaslt
- rocmPackages.mscclpp
- rocmPackages.aotriton
- rocmPackages.aqlprofile
- adaptivecppWithRocm
- rocmPackages.composable_kernel
- rocmPackages.rocfft
- rocmPackages.rocm-tests
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.hiprt
- rocmPackages.rocrand
- rocmPackages.rocblas
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.hipcub
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.rocwmma
- rocmPackages.tensile
- rocmPackages.hipsparse
- rocmPackages.hipsparselt
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.rocshmem
- rocmPackages.rocalution
- rocmPackages.mivisionx-cpu
- rocmPackages.rocprofiler
- rocmPackages.rccl
- rocmPackages.rocr-debug-agent
- rocmPackages.rocprofiler-sdk

---

rocmPackages.rocsolver
<pre>Job completed: /build/roclapack_getf2_small_zb-gfx906-44609c.o
Job completed: /build/roclapack_getf2_small_z-gfx908-2116c6.o
Job completed: /build/roclapack_getf2_small_z-gfx906-154b8e.o
Job completed: /build/roclapack_getf2_small_zb-gfx908-35b242.o
Job completed: /build/roclapack_getf2_small_cb-gfx90a-2ebdb5.o
Job completed: /build/roclapack_getf2_small_c-gfx90a-300b49.o
Job completed: /build/roclapack_getf2_small_cb-gfx942-12a8b4.o
Job completed: CMakeFiles/rocsolver.dir/specialized/roclapack_getf2_small_cb.cpp.o
Job completed: /build/roclapack_getf2_small_c-gfx942-ac7fdf.o
Job completed: CMakeFiles/rocsolver.dir/specialized/roclapack_getf2_small_c.cpp.o
Job completed: /build/roclapack_getf2_small_zb-gfx90a-4a6613.o
Job completed: /build/roclapack_getf2_small_z-gfx90a-39d4fd.o
Job completed: /build/roclapack_getf2_small_zb-gfx942-b42496.o
Job completed: /build/roclapack_getf2_small_z-gfx942-57d278.o
Job completed: CMakeFiles/rocsolver.dir/specialized/roclapack_getf2_small_zb.cpp.o
Job completed: CMakeFiles/rocsolver.dir/specialized/roclapack_getf2_small_z.cpp.o
make[2]: Leaving directory &#x27;/build/source/projects/rocsolver/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:151: library/src/CMakeFiles/rocsolver.dir/all] Error 2
make[1]: Leaving directory &#x27;/build/source/projects/rocsolver/build&#x27;
make: *** [Makefile:159: all] Error 2</pre>
