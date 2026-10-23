From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Fri, 23 Oct 2026 15:37:21 +0000
Message-ID: <563157.c6368634459@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6368634459
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial change list

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --skip-package python314Packages.torch --skip-package-regex rocmPackages_7 --skip-package-regex python313*`
Commit: `fd5f510ccc132532b4d266e0cf7aa5123b979854`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- rocmPackages.composable_kernel_base
- rocmPackages_10.composable_kernel_base

  ❌ 3 packages failed to build:

- ollama-rocm
- rocmPackages.amd-aiter (rocmPackages_10.amd-aiter)
- opensplatWithRocm

  ✅ 82 packages built:

- btop-rocm
- llvmPackages_23.openmp
- adaptivecpp
- adaptivecppWithRocm
- adaptivecppWithCuda
- magma (magma-hip)
- rocmPackages.amdsmi (rocmPackages_10.amdsmi)
- rocmPackages.aotriton (rocmPackages_10.aotriton)
- rocmPackages.aqlprofile (rocmPackages_10.aqlprofile)
- rocmPackages.ck4inductor (rocmPackages_10.ck4inductor)
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocm-toolchain, rocmPackages.rocm-toolchain, rocmPackages_10.clang, rocmPackages_10.llvm.clang, rocmPackages_10.llvm.rocm-toolchain, rocmPackages_10.rocm-toolchain)
- rocmPackages.clr (rocmPackages_10.clr)
- rocmPackages.composable_kernel (rocmPackages_10.composable_kernel)
- rocmPackages.hip-common (rocmPackages_10.hip-common)
- rocmPackages.hipblas (rocmPackages_10.hipblas)
- rocmPackages.half (rocmPackages_10.half)
- rocmPackages.hipblas-common (rocmPackages_10.hipblas-common)
- rocmPackages.hipcc (rocmPackages_10.hipcc)
- rocmPackages.hipblaslt (rocmPackages_10.hipblaslt)
- rocmPackages.hipcub (rocmPackages_10.hipcub)
- rocmPackages.hipfile (rocmPackages_10.hipfile)
- rocmPackages.hipfort (rocmPackages_10.hipfort)
- rocmPackages.hipify (rocmPackages_10.hipify)
- rocmPackages.hipfft (rocmPackages_10.hipfft)
- rocmPackages.hiprand (rocmPackages_10.hiprand)
- rocmPackages.hiprt (rocmPackages_10.hiprt)
- rocmPackages.hipsparse (rocmPackages_10.hipsparse)
- rocmPackages.hipsolver (rocmPackages_10.hipsolver)
- rocmPackages.libdivide (rocmPackages_10.libdivide)
- rocmPackages.llvm.bintools (rocmPackages_10.llvm.bintools)
- rocmPackages.llvm.clang-unwrapped (rocmPackages_10.llvm.clang-unwrapped)
- rocmPackages.llvm.compiler-rt (rocmPackages.llvm.compiler-rt-libc, rocmPackages_10.llvm.compiler-rt, rocmPackages_10.llvm.compiler-rt-libc)
- rocmPackages.llvm.libcxx (rocmPackages_10.llvm.libcxx)
- rocmPackages.llvm.lld (rocmPackages_10.llvm.lld)
- rocmPackages.llvm.llvm (rocmPackages_10.llvm.llvm)
- rocmPackages.openmp (rocmPackages.llvm.openmp, rocmPackages_10.llvm.openmp, rocmPackages_10.openmp)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv, rocmPackages_10.llvm.rocmClangStdenv, rocmPackages_10.rocmClangStdenv, rocmPackages_10.stdenv)
- rocmPackages.hipsparselt (rocmPackages_10.hipsparselt)
- llama-cpp-rocm
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_10.miopen-hip, rocmPackages_10.miopen)
- rocmPackages.migraphx (rocmPackages_10.migraphx)
- rocmPackages.mpi (rocmPackages.openmpi, rocmPackages_10.mpi, rocmPackages_10.openmpi)
- rocmPackages.rccl (rocmPackages_10.rccl)
- rocmPackages.mivisionx-cpu (rocmPackages_10.mivisionx-cpu)
- rocmPackages.rocalution (rocmPackages_10.rocalution)
- rocmPackages.rocblas (rocmPackages_10.rocblas)
- rocmPackages.rdc (rocmPackages_10.rdc)
- rocmPackages.rocfft (rocmPackages_10.rocfft)
- rocmPackages.rocgdb (rocmPackages_10.rocgdb)
- rocmPackages.rocm-cmake (rocmPackages_10.rocm-cmake)
- rocmPackages.rocm-comgr (rocmPackages_10.rocm-comgr)
- rocmPackages.rocm-core (rocmPackages_10.rocm-core)
- rocmPackages.rocm-device-libs (rocmPackages_10.rocm-device-libs)
- rocmPackages.rocm-runtime (rocmPackages_10.rocm-runtime)
- rocmPackages.rocm-smi (rocmPackages_10.rocm-smi)
- rocmPackages.rocm-tests (rocmPackages_10.rocm-tests)
- rocmPackages.rocminfo (rocmPackages_10.rocminfo)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_10.mivisionx, rocmPackages_10.mivisionx-hip)
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock, rocmPackages_10.rocmlir, rocmPackages_10.rocmlir-rock)
- rocmPackages.rocmlir-triton (rocmPackages_10.rocmlir-triton)
- rocmPackages.rocprim (rocmPackages_10.rocprim)
- rocmPackages.rocprof-trace-decoder (rocmPackages_10.rocprof-trace-decoder)
- rocmPackages.rocprofiler (rocmPackages_10.rocprofiler)
- rocmPackages.rocprof-compute-viewer (rocmPackages_10.rocprof-compute-viewer)
- rocmPackages.rocprofiler-register (rocmPackages_10.rocprofiler-register)
- rocmPackages.rocr-debug-agent (rocmPackages_10.rocr-debug-agent)
- rocmPackages.rocrand (rocmPackages_10.rocrand)
- rocmPackages.rocshmem (rocmPackages_10.rocshmem)
- rocmPackages.rocsolver (rocmPackages_10.rocsolver)
- rocmPackages.rocsparse (rocmPackages_10.rocsparse)
- rocmPackages.rocthrust (rocmPackages_10.rocthrust)
- rocmPackages.roctracer (rocmPackages_10.roctracer)
- rocmPackages.rocwmma (rocmPackages_10.rocwmma)
- rocmPackages.rpp (rocmPackages.rpp-hip, rocmPackages_10.rpp, rocmPackages_10.rpp-hip)
- rocmPackages.rpp-cpu (rocmPackages_10.rpp-cpu)
- rocmPackages.tensile (rocmPackages_10.tensile)
- rocmPackages.rocdbgapi (rocmPackages_10.rocdbgapi)
- rocmPackages_10.rocm-docs-core
- rocmPackages.rocprofiler-sdk (rocmPackages_10.rocprofiler-sdk)
- stable-diffusion-cpp-rocm
- voxtype-hip
- zluda
