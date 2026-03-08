From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm: fix infinite loop in llvm legalize for AVX512 targets between v64i8 <-> v32i16
Date: Sun, 08 Mar 2026 23:45:23 +0000
Message-ID: <497818.c4020284487@nixpkgs.nixlore.dev>
In-Reply-To: <497818@nixpkgs.nixlore.dev>
References: <497818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497818#issuecomment-4020284487
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497818 --additional-package pkgsRocm.whisper-cpp --skip-package-regex python314Packages.*`
Commit: `66426604f13024aeac357ec4a13c7cff6fdd05e3`

---
### `x86_64-linux`

  :white_check_mark: 101 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- llama-cpp-rocm
- llama-cpp-rocm.dev
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- opensplatWithRocm
- pkgsRocm.whisper-cpp
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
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
- rocmPackages.rocm-comgr
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprof-trace-decoder
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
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
