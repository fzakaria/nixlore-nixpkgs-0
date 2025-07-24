From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Thu, 24 Jul 2025 03:27:39 +0000
Message-ID: <427944.c3111833856@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3111833856
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427944 --checkout commit --skip-package-regex python312Packages.*`
Commit: `ed91505e5da879d0d59881a1554ad5089ad68e06`

---
### `x86_64-linux`

  :x: 34 packages failed to build:

- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.amdsmi (rocmPackages_6.amdsmi)
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.ck4inductor (rocmPackages_6.ck4inductor)
- rocmPackages.ck4inductor.dist (rocmPackages_6.ck4inductor.dist)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rccl-tests (rocmPackages_6.rccl-tests)
- rocmPackages.rccl-tests.test (rocmPackages_6.rccl-tests.test)
- rocmPackages.rdc (rocmPackages_6.rdc)
- rocmPackages.rdc.doc (rocmPackages_6.rdc.doc)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocmPath (rocmPackages_6.rocmPath)
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock, rocmPackages_6.rocmlir, rocmPackages_6.rocmlir-rock)
- rocmPackages.rocsolver (rocmPackages_6.rocsolver)
- rocmPackages.rocsparse (rocmPackages_6.rocsparse)
- rocmPackages.triton (rocmPackages_6.triton)
- rocmPackages.triton.dist (rocmPackages_6.triton.dist)
- zluda

  :white_check_mark: 74 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- blender-hip
- btop-rocm
- frigate
- rocmPackages.aqlprofile (rocmPackages_6.aqlprofile)
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocmcxx, rocmPackages_6.clang, rocmPackages_6.llvm.clang, rocmPackages_6.llvm.rocmcxx)
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.half (rocmPackages_6.half)
- rocmPackages.hip-common (rocmPackages_6.hip-common)
- rocmPackages.hipblas-common (rocmPackages_6.hipblas-common)
- rocmPackages.hipblaslt (rocmPackages_6.hipblaslt)
- rocmPackages.hipcc (rocmPackages_6.hipcc)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hipfort (rocmPackages_6.hipfort)
- rocmPackages.hipify (rocmPackages_6.hipify)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hsakmt (rocmPackages.rocm-runtime, rocmPackages_6.hsakmt, rocmPackages_6.rocm-runtime)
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
- rocmPackages.stdenv (rocmPackages.llvm.rocmClangStdenv, rocmPackages_6.llvm.rocmClangStdenv, rocmPackages_6.stdenv)
- rocmPackages.mpi (rocmPackages.openmpi, rocmPackages_6.mpi, rocmPackages_6.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev, rocmPackages_6.mpi.dev, rocmPackages_6.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man, rocmPackages_6.mpi.man, rocmPackages_6.openmpi.man)
- rocmPackages.mscclpp (rocmPackages_6.mscclpp)
- rocmPackages.rocdbgapi (rocmPackages_6.rocdbgapi)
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
- rocmPackages.rocminfo (rocmPackages_6.rocminfo)
- rocmPackages.rocprim (rocmPackages_6.rocprim)
- rocmPackages.rocprofiler (rocmPackages_6.rocprofiler)
- rocmPackages.rocprofiler-register (rocmPackages_6.rocprofiler-register)
- rocmPackages.rocr-debug-agent (rocmPackages_6.rocr-debug-agent)
- rocmPackages.rocrand (rocmPackages_6.rocrand)
- rocmPackages.rocthrust (rocmPackages_6.rocthrust)
- rocmPackages.roctracer (rocmPackages_6.roctracer)
- rocmPackages.rocwmma (rocmPackages_6.rocwmma)
- rocmPackages.rpp (rocmPackages.rpp-hip, rocmPackages_6.rpp, rocmPackages_6.rpp-hip)
- rocmPackages.rpp-cpu (rocmPackages_6.rpp-cpu)
- rocmPackages.tensile (rocmPackages_6.tensile)
- rocmPackages.tensile.dist (rocmPackages_6.tensile.dist)

---

Error logs: `x86_64-linux`

rocmPackages.amdsmi
<pre>Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/jk1zfcp910g7dbdhpiqkqjdh87d856iw-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/dd78bn0jzi8akg7dbv821wp9azac87b5-c3864bf6171970d86dc50fd23f06377736823997.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 171.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej
patching file src/CMakeLists.txt
Hunk #1 FAILED at 81.
This system runs on free software and spite.
1 out of 1 hunk FAILED -- saving rejects to file src/CMakeLists.txt.rej</pre>

rocmPackages.rccl
<pre>Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/3c0hw6pr5mw2l1mkd34rq3qrxw2c85q9-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/k7vrw435yr1sqf9icgg0ymjxzs6883is-fix-mainline-support-and-ub.diff
patching file src/include/bootstrap.h
patching file src/misc/rocmwrap.cc
patching file src/nccl.h.in
patching file src/proxy.cc
Hunk #1 succeeded at 930 (offset -35 lines).
patching file src/transport/net_ib.cc
Hunk #1 succeeded at 625 (offset 52 lines).
Hunk #2 FAILED at 586.
Hunk #3 succeeded at 665 (offset 53 lines).
Hunk #4 succeeded at 691 (offset 53 lines).
1 out of 4 hunks FAILED -- saving rejects to file src/transport/net_ib.cc.rej
patching file tools/ib-test/include/nccl.h
patching file tools/topo_expl/include/nccl.h</pre>

rocmPackages.rocblas
<pre>https://cache.nixos.org/b3cbxdj48zfk6q7n2z1bp8scdhsh0hp0.narinfo
This system runs on free software and spite.
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/vxkndcwy0dcrxp00s33pch0whfg63q8v-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/04x9sfq554jgzhafdkpyznpk0azglwp0-Extend-rocBLAS-HIP-ISA-compatibility.patch
patching file library/src/handle.cpp
Hunk #1 succeeded at 122 (offset 5 lines).
Hunk #2 succeeded at 150 with fuzz 2 (offset 17 lines).
patching file library/src/rocblas_auxiliary.cpp
Hunk #1 succeeded at 904 (offset -321 lines).
Hunk #2 succeeded at 917 (offset -321 lines).
patching file library/src/tensile_host.cpp
Hunk #1 succeeded at 287 (offset 42 lines).
Hunk #2 succeeded at 303 (offset 42 lines).
Hunk #3 succeeded at 877 (offset 63 lines).
substituteStream() in derivation rocblas-6.4.1: ERROR: pattern 4.42.0 doesn't match anything in file 'CMakeLists.txt'</pre>

rocmPackages.rocmlir
<pre>This system runs on free software and spite.
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/2hl4xs26wp721anbgds78pwj81gcfi68-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/hmgm7nqfh18pcjwxmfr372hyvx0xwbhk-initparamdata-sort-const.patch
patching file mlir/include/mlir/Dialect/Rock/Tuning/GridwiseGemmParams.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file mlir/include/mlir/Dialect/Rock/Tuning/GridwiseGemmParams.h.rej</pre>

rocmPackages.rocsparse
<pre>Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx12-generic-b69045.o
Job completed: /build/rocsparse_bsrxmv_spzl_17_32-gfx9-generic-d243b1.o
Job completed: /build/rocsparse_bsrxmv_spzl_17_32-gfx900-f70803.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx1200-104b47.o
Job completed: /build/rocsparse_bsrxmv_spzl_17_32-gfx906-99e4dd.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx1201-1eb1dd.o
Job completed: /build/rocsparse_bsrxmv_spzl_17_32-gfx908-7281ce.o
Job completed: /build/rocsparse_bsrxmv_spzl_17_32-gfx90a-1d3332.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx9-4-generic-a804a3.o
Job completed: /build/rocsparse_bsrxmv_spzl_17_32-gfx942-f78368.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx9-generic-05295d.o
Job completed: CMakeFiles/rocsparse.dir/src/level2/rocsparse_bsrxmv_spzl_17_32.cpp.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx900-e77ebc.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx906-23f982.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx908-366784.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx90a-c03613.o
Job completed: /build/rocsparse_bsrxmv_spzl_4x4-gfx942-06d3a7.o
Job completed: CMakeFiles/rocsparse.dir/src/level2/rocsparse_bsrxmv_spzl_4x4.cpp.o
make[1]: *** [CMakeFiles/Makefile2:106: library/CMakeFiles/rocsparse.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

rocmPackages.triton
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/gyhqgfml2pk7smp38brb0f3h4rw2rn9r-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/utils/nightly.pypirc"
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
substituteStream() in derivation python3.13-triton-v3.3.1: ERROR: pattern curr_version\ \!=\ version doesn't match anything in file 'python/setup.py'</pre>
