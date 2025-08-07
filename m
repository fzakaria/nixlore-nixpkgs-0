From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Thu, 07 Aug 2025 06:49:36 +0000
Message-ID: <427944.c3162731195@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3162731195
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427944 --checkout commit --skip-package-regex python312Packages.*`
Commit: `2758d5217f45d02697d6315d429fba99688c415a`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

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
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rocmPackages.rdc (rocmPackages_6.rdc)
- rocmPackages.rdc.doc (rocmPackages_6.rdc.doc)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocmPath (rocmPackages_6.rocmPath)
- rocmPackages.rocsolver (rocmPackages_6.rocsolver)
- zluda

  :white_check_mark: 90 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- blender-hip
- btop-rocm
- frigate
- rocmPackages.aqlprofile (rocmPackages_6.aqlprofile)
- rocmPackages.ck4inductor (rocmPackages_6.ck4inductor)
- rocmPackages.ck4inductor.dist (rocmPackages_6.ck4inductor.dist)
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocmcxx, rocmPackages_6.clang, rocmPackages_6.llvm.clang, rocmPackages_6.llvm.rocmcxx)
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.half (rocmPackages_6.half)
- rocmPackages.hip-common (rocmPackages_6.hip-common)
- rocmPackages.hipblas-common (rocmPackages_6.hipblas-common)
- rocmPackages.hipblaslt (rocmPackages_6.hipblaslt)
- rocmPackages.hipblaslt.benchmark (rocmPackages_6.hipblaslt.benchmark)
- rocmPackages.hipcc (rocmPackages_6.hipcc)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hipfort (rocmPackages_6.hipfort)
- rocmPackages.hipify (rocmPackages_6.hipify)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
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
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rccl-tests (rocmPackages_6.rccl-tests)
- rocmPackages.rccl-tests.test (rocmPackages_6.rccl-tests.test)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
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
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock, rocmPackages_6.rocmlir, rocmPackages_6.rocmlir-rock)
- rocmPackages.rocprim (rocmPackages_6.rocprim)
- rocmPackages.rocprofiler (rocmPackages_6.rocprofiler)
- rocmPackages.rocprofiler-register (rocmPackages_6.rocprofiler-register)
- rocmPackages.rocr-debug-agent (rocmPackages_6.rocr-debug-agent)
- rocmPackages.rocrand (rocmPackages_6.rocrand)
- rocmPackages.rocsparse (rocmPackages_6.rocsparse)
- rocmPackages.rocthrust (rocmPackages_6.rocthrust)
- rocmPackages.roctracer (rocmPackages_6.roctracer)
- rocmPackages.rocwmma (rocmPackages_6.rocwmma)
- rocmPackages.rpp (rocmPackages.rpp-hip, rocmPackages_6.rpp, rocmPackages_6.rpp-hip)
- rocmPackages.rpp-cpu (rocmPackages_6.rpp-cpu)
- rocmPackages.tensile (rocmPackages_6.tensile)
- rocmPackages.tensile.dist (rocmPackages_6.tensile.dist)
- rocmPackages.triton (rocmPackages_6.triton)
- rocmPackages.triton-llvm (rocmPackages_6.triton-llvm)
- rocmPackages.triton-llvm.doc (rocmPackages_6.triton-llvm.doc)
- rocmPackages.triton-llvm.man (rocmPackages_6.triton-llvm.man)
- rocmPackages.triton.dist (rocmPackages_6.triton.dist)

---

Error logs: `x86_64-linux`

rocmPackages.amdsmi
<pre>Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/gvp8zagy6y0h8xaim9syld9h9w5fz21j-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/dd78bn0jzi8akg7dbv821wp9azac87b5-c3864bf6171970d86dc50fd23f06377736823997.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 171.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej
patching file src/CMakeLists.txt
Hunk #1 FAILED at 81.
1 out of 1 hunk FAILED -- saving rejects to file src/CMakeLists.txt.rej</pre>

rocmPackages.rocalution
<pre> 4536 |         return rocsparse_dcsritilu0_compute(handle,
      |                ^
/nix/store/9qls11az8a5caa0bxc85i0748q6sc4j0-rocsparse-6.4.2/include/rocsparse/internal/precond/rocsparse_csritilu0.h:269:16: note: 'rocsparse_dcsritilu0_compute' has been explicitly marked deprecated here
  269 | __attribute__((deprecated("This function is deprecated and will be removed in a future release. "
      |                ^
/build/source/src/base/hip/hip_sparse.cpp:4568:16: warning: 'rocsparse_ccsritilu0_compute' is deprecated: This function is deprecated and will be removed in a future release. Use rocsparse_ccsritilu0_compute_ex instead. [-Wdeprecated-declarations]
 4568 |         return rocsparse_ccsritilu0_compute(handle,
      |                ^
/nix/store/9qls11az8a5caa0bxc85i0748q6sc4j0-rocsparse-6.4.2/include/rocsparse/internal/precond/rocsparse_csritilu0.h:287:16: note: 'rocsparse_ccsritilu0_compute' has been explicitly marked deprecated here
  287 | __attribute__((deprecated("This function is deprecated and will be removed in a future release. "
      |                ^
/build/source/src/base/hip/hip_sparse.cpp:4600:16: warning: 'rocsparse_zcsritilu0_compute' is deprecated: This function is deprecated and will be removed in a future release. Use rocsparse_zcsritilu0_compute_ex instead. [-Wdeprecated-declarations]
 4600 |         return rocsparse_zcsritilu0_compute(handle,
      |                ^
/nix/store/9qls11az8a5caa0bxc85i0748q6sc4j0-rocsparse-6.4.2/include/rocsparse/internal/precond/rocsparse_csritilu0.h:305:16: note: 'rocsparse_zcsritilu0_compute' has been explicitly marked deprecated here
  305 | __attribute__((deprecated("This function is deprecated and will be removed in a future release. "
      |                ^
8 warnings generated when compiling for host.
make[1]: *** [CMakeFiles/Makefile2:140: src/CMakeFiles/rocalution_hip.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

rocmPackages.rocsolver
<pre>1 error generated when compiling for gfx1100.
1 error generated when compiling for gfx1010.
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:614: library/src/CMakeFiles/rocsolver.dir/specialized/roclapack_getf2_small_cb.cpp.o] Error 1
1 error generated when compiling for gfx1030.
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:96: library/src/CMakeFiles/rocsolver.dir/common/rocsolver_handle.cpp.o] Error 1
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:446: library/src/CMakeFiles/rocsolver.dir/specialized/roclapack_potf2_specialized_kernels_c.cpp.o] Error 1
1 error generated when compiling for gfx1030.
1 error generated when compiling for gfx1030.
1 error generated when compiling for gfx1100.
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:670: library/src/CMakeFiles/rocsolver.dir/specialized/roclapack_getri_specialized_kernels_c.cpp.o] Error 1
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:138: library/src/CMakeFiles/rocsolver.dir/specialized/rocauxiliary_larf_specialized_kernels_s.cpp.o] Error 1
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:656: library/src/CMakeFiles/rocsolver.dir/specialized/roclapack_getri_specialized_kernels_d.cpp.o] Error 1
1 error generated when compiling for gfx1030.
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:82: library/src/CMakeFiles/rocsolver.dir/common/buildinfo.cpp.o] Error 1
1 error generated when compiling for gfx1010.
make[2]: *** [library/src/CMakeFiles/rocsolver.dir/build.make:740: library/src/CMakeFiles/rocsolver.dir/specialized/roclapack_trtri_specialized_kernels_z.cpp.o] Error 1
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:151: library/src/CMakeFiles/rocsolver.dir/all] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:159: all] Error 2</pre>
