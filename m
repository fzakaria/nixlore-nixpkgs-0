From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 15 Sep 2025 06:17:07 +0000
Message-ID: <427944.c3290636734@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3290636734
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427944 --checkout commit --additional-package rocmPackages.gfx906.rocm-tests.passthru.tests.torch --additional-package rocmPackages.gfx1100.rocm-tests.passthru.tests.torch`
Commit: `d844a2f11124be2a736e9ac3eb6fcefefd8012bd`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- llama-cpp-rocm

  :white_check_mark: 137 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- blender-hip
- btop-rocm
- magma (magma-hip)
- magma-cuda-static
- magma-cuda-static.test
- magma.test (magma-hip.test)
- ollama-rocm
- opensplatWithCuda
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.amdsmi (rocmPackages_6.amdsmi)
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.aotriton.debug (rocmPackages_6.aotriton.debug)
- rocmPackages.aqlprofile (rocmPackages_6.aqlprofile)
- rocmPackages.ck4inductor (rocmPackages_6.ck4inductor)
- rocmPackages.ck4inductor.dist (rocmPackages_6.ck4inductor.dist)
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocmcxx, rocmPackages_6.clang, rocmPackages_6.llvm.clang, rocmPackages_6.llvm.rocmcxx)
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.debug (rocmPackages_6.clr.debug)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.gfx1100.rocm-tests.passthru.tests.torch
- rocmPackages.gfx1100.rocm-tests.passthru.tests.torch.cxxdev
- rocmPackages.gfx1100.rocm-tests.passthru.tests.torch.dev
- rocmPackages.gfx1100.rocm-tests.passthru.tests.torch.dist
- rocmPackages.gfx1100.rocm-tests.passthru.tests.torch.lib
- rocmPackages.gfx906.rocm-tests.passthru.tests.torch
- rocmPackages.gfx906.rocm-tests.passthru.tests.torch.cxxdev
- rocmPackages.gfx906.rocm-tests.passthru.tests.torch.dev
- rocmPackages.gfx906.rocm-tests.passthru.tests.torch.dist
- rocmPackages.gfx906.rocm-tests.passthru.tests.torch.lib
- rocmPackages.half (rocmPackages_6.half)
- rocmPackages.hip-common (rocmPackages_6.hip-common)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipblas-common (rocmPackages_6.hipblas-common)
- rocmPackages.hipblaslt (rocmPackages_6.hipblaslt)
- rocmPackages.hipblaslt.benchmark (rocmPackages_6.hipblaslt.benchmark)
- rocmPackages.hipcc (rocmPackages_6.hipcc)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hipfort (rocmPackages_6.hipfort)
- rocmPackages.hipify (rocmPackages_6.hipify)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hiprt (rocmPackages_6.hiprt)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.hsakmt (rocmPackages.rocm-runtime, rocmPackages_6.hsakmt, rocmPackages_6.rocm-runtime)
- rocmPackages.hsakmt.debug (rocmPackages.rocm-runtime.debug, rocmPackages_6.hsakmt.debug, rocmPackages_6.rocm-runtime.debug)
- rocmPackages.llvm.bintools (rocmPackages_6.llvm.bintools)
- rocmPackages.llvm.clang-tools (rocmPackages_6.llvm.clang-tools)
- rocmPackages.llvm.clang-unwrapped (rocmPackages_6.llvm.clang-unwrapped)
- rocmPackages.llvm.clang-unwrapped.debug (rocmPackages_6.llvm.clang-unwrapped.debug)
- rocmPackages.llvm.clang-unwrapped.dev (rocmPackages_6.llvm.clang-unwrapped.dev)
- rocmPackages.llvm.clang-unwrapped.lib (rocmPackages_6.llvm.clang-unwrapped.lib)
- rocmPackages.llvm.clang-unwrapped.python (rocmPackages_6.llvm.clang-unwrapped.python)
- rocmPackages.llvm.compiler-rt (rocmPackages.llvm.compiler-rt-libc, rocmPackages_6.llvm.compiler-rt, rocmPackages_6.llvm.compiler-rt-libc)
- rocmPackages.llvm.compiler-rt.dev (rocmPackages.llvm.compiler-rt-libc.dev, rocmPackages_6.llvm.compiler-rt-libc.dev, rocmPackages_6.llvm.compiler-rt.dev)
- rocmPackages.llvm.libcxx (rocmPackages_6.llvm.libcxx)
- rocmPackages.llvm.libcxx.dev (rocmPackages_6.llvm.libcxx.dev)
- rocmPackages.llvm.libunwind (rocmPackages_6.llvm.libunwind)
- rocmPackages.llvm.libunwind.dev (rocmPackages_6.llvm.libunwind.dev)
- rocmPackages.llvm.lld (rocmPackages_6.llvm.lld)
- rocmPackages.llvm.lld.dev (rocmPackages_6.llvm.lld.dev)
- rocmPackages.llvm.lld.lib (rocmPackages_6.llvm.lld.lib)
- rocmPackages.llvm.llvm (rocmPackages_6.llvm.llvm)
- rocmPackages.llvm.llvm.dev (rocmPackages_6.llvm.llvm.dev)
- rocmPackages.llvm.llvm.lib (rocmPackages_6.llvm.llvm.lib)
- rocmPackages.llvm.llvm.python (rocmPackages_6.llvm.llvm.python)
- rocmPackages.openmp (rocmPackages.llvm.openmp, rocmPackages_6.llvm.openmp, rocmPackages_6.openmp)
- rocmPackages.openmp.dev (rocmPackages.llvm.openmp.dev, rocmPackages_6.llvm.openmp.dev, rocmPackages_6.openmp.dev)
- rocmPackages.rocm-merged-llvm (rocmPackages.llvm.rocm-merged-llvm, rocmPackages_6.llvm.rocm-merged-llvm, rocmPackages_6.rocm-merged-llvm)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv, rocmPackages_6.llvm.rocmClangStdenv, rocmPackages_6.rocmClangStdenv, rocmPackages_6.stdenv)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rocmPackages.mpi (rocmPackages.openmpi, rocmPackages_6.mpi, rocmPackages_6.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev, rocmPackages_6.mpi.dev, rocmPackages_6.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man, rocmPackages_6.mpi.man, rocmPackages_6.openmpi.man)
- rocmPackages.mscclpp (rocmPackages_6.mscclpp)
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rdc (rocmPackages_6.rdc)
- rocmPackages.rdc.doc (rocmPackages_6.rdc.doc)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocdbgapi (rocmPackages_6.rocdbgapi)
- rocmPackages.rocdbgapi.doc (rocmPackages_6.rocdbgapi.doc)
- rocmPackages.rocfft (rocmPackages_6.rocfft)
- rocmPackages.rocgdb (rocmPackages_6.rocgdb)
- rocmPackages.rocm-bandwidth-test (rocmPackages_6.rocm-bandwidth-test)
- rocmPackages.rocm-cmake (rocmPackages_6.rocm-cmake)
- rocmPackages.rocm-comgr (rocmPackages_6.rocm-comgr)
- rocmPackages.rocm-core (rocmPackages_6.rocm-core)
- rocmPackages.rocm-device-libs (rocmPackages_6.rocm-device-libs)
- rocmPackages.rocm-docs-core (rocmPackages_6.rocm-docs-core)
- rocmPackages.rocm-docs-core.dist (rocmPackages_6.rocm-docs-core.dist)
- rocmPackages.rocm-smi (rocmPackages_6.rocm-smi)
- rocmPackages.rocm-tests (rocmPackages_6.rocm-tests)
- rocmPackages.rocmPath (rocmPackages_6.rocmPath)
- rocmPackages.rocminfo (rocmPackages_6.rocminfo)
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock, rocmPackages_6.rocmlir, rocmPackages_6.rocmlir-rock)
- rocmPackages.rocprim (rocmPackages_6.rocprim)
- rocmPackages.rocprofiler (rocmPackages_6.rocprofiler)
- rocmPackages.rocprofiler-register (rocmPackages_6.rocprofiler-register)
- rocmPackages.rocr-debug-agent (rocmPackages_6.rocr-debug-agent)
- rocmPackages.rocrand (rocmPackages_6.rocrand)
- rocmPackages.rocsolver (rocmPackages_6.rocsolver)
- rocmPackages.rocsparse (rocmPackages_6.rocsparse)
- rocmPackages.rocthrust (rocmPackages_6.rocthrust)
- rocmPackages.roctracer (rocmPackages_6.roctracer)
- rocmPackages.rocwmma (rocmPackages_6.rocwmma)
- rocmPackages.rpp (rocmPackages.rpp-hip, rocmPackages_6.rpp, rocmPackages_6.rpp-hip)
- rocmPackages.rpp-cpu (rocmPackages_6.rpp-cpu)
- rocmPackages.tensile (rocmPackages_6.tensile)
- rocmPackages.tensile.dist (rocmPackages_6.tensile.dist)
- zluda

---

Error logs: `x86_64-linux`

llama-cpp-rocm
<pre>Job completed: /build/mmq-instance-q5_0-gfx908-4eed84.o
Job completed: /build/mmq-instance-q5_0-gfx90a-4aae84.o
Job completed: /build/mmq-instance-q5_0-gfx942-67d1da.o
Job completed: ggml/src/ggml-hip/CMakeFiles/ggml-hip.dir/__/ggml-cuda/template-instances/mmq-instance-q5_0.cu.o
[191/213] Building HIP object ggml/src/ggml-hip/CMakeFiles/ggml-hip.dir/__/ggml-cuda/template-instances/mmq-instance-q2_k.cu.o
Job completed: /build/mmq-instance-q2_k-gfx1010-671ae6.o
Job completed: /build/mmq-instance-q2_k-gfx1030-3d38cd.o
Job completed: /build/mmq-instance-q2_k-gfx1100-d8e9fa.o
Job completed: /build/mmq-instance-q2_k-gfx1101-e3873e.o
Job completed: /build/mmq-instance-q2_k-gfx1102-f8663d.o
Job completed: /build/mmq-instance-q2_k-gfx1151-92a513.o
Job completed: /build/mmq-instance-q2_k-gfx1200-6c9408.o
Job completed: /build/mmq-instance-q2_k-gfx1201-019565.o
Job completed: /build/mmq-instance-q2_k-gfx900-09a182.o
Job completed: /build/mmq-instance-q2_k-gfx906-4a4bf7.o
Job completed: /build/mmq-instance-q2_k-gfx908-05e6ce.o
Job completed: /build/mmq-instance-q2_k-gfx90a-c5abc9.o
Job completed: /build/mmq-instance-q2_k-gfx942-c35912.o
Job completed: ggml/src/ggml-hip/CMakeFiles/ggml-hip.dir/__/ggml-cuda/template-instances/mmq-instance-q2_k.cu.o
ninja: build stopped: subcommand failed.</pre>
