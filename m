From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages.rocminfo: don't propagate python3
Date: Sun, 31 Aug 2025 20:36:22 +0000
Message-ID: <438399.c3240395669@nixpkgs.nixlore.dev>
In-Reply-To: <438399@nixpkgs.nixlore.dev>
References: <438399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438399#issuecomment-3240395669
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438399 --checkout commit`
Commit: `29901b4b5271cf7eb36ced3201c6973dc6a68fd2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rocmPackages.hiprt (rocmPackages_6.hiprt)

  :white_check_mark: 62 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- blender-hip
- llama-cpp-rocm
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipblaslt (rocmPackages_6.hipblaslt)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- rocmPackages.mpi (rocmPackages.openmpi, rocmPackages_6.mpi, rocmPackages_6.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev, rocmPackages_6.mpi.dev, rocmPackages_6.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man, rocmPackages_6.mpi.man, rocmPackages_6.openmpi.man)
- rocmPackages.mscclpp (rocmPackages_6.mscclpp)
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rccl-tests (rocmPackages_6.rccl-tests)
- rocmPackages.rccl-tests.test (rocmPackages_6.rccl-tests.test)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocfft (rocmPackages_6.rocfft)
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

rocmPackages.hiprt
<pre>      |                    ^
/build/source/contrib/Orochi/ParallelPrimitives/RadixSort.h:133:15: note: move assignment operator of 'RadixSort' is implicitly deleted because field 'm_oroutils' is of reference type 'OrochiUtils &'
  133 |         OrochiUtils& m_oroutils;
      |                      ^
/build/source/contrib/Orochi/ParallelPrimitives/RadixSort.h:62:49: note: replace 'default' with 'delete'
   62 |         RadixSort& operator=( RadixSort&& ) noexcept = default;
      |                                                        ^~~~~~~
      |                                                        delete
1 warning and 10 errors generated.
make[2]: *** [CMakeFiles/hiprt02005.dir/build.make:135: CMakeFiles/hiprt02005.dir/hiprt/impl/Compiler.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
1 warning generated.
8 warnings generated.
8 warnings generated.
3 warnings generated.
1 warning generated.
1 warning generated.
8 warnings generated.
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/hiprt02005.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
