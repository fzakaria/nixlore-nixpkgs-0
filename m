From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: backport patch to fix an ICE on aarch64
Date: Sat, 19 Sep 2026 14:55:01 +0000
Message-ID: <564868.c5742838843@nixpkgs.nixlore.dev>
In-Reply-To: <564868@nixpkgs.nixlore.dev>
References: <564868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564868#issuecomment-5742838843
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564868`
Commit: `99bb9193fbeac47d8b1de1fb3e260428c7a0aa6c`

---
### `aarch64-linux`

  ⏩ 47 packages marked as broken and skipped:

- cudaPackages.nvbandwidth
- gimp2Plugins.resynthesizer
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-cufft
- haskellPackages.Obsidian
- haskellPackages.wigner-ville-accelerate
- haskellPackages.accelerate-fourier-benchmark
- haskellPackages.accelerate-blas
- magma-cuda
- nixl
- haskellPackages.accelerate-cuda
- python313Packages.cuda-core
- python313Packages.cuda-tile
- python313Packages.deep-gemm
- python313Packages.flash-attn
- python313Packages.flash-attn-3
- python313Packages.flashinfer-python
- python313Packages.libmobility
- python313Packages.nixl
- python313Packages.numba-cuda
- python313Packages.nccl4py
- python313Packages.nvmath-python
- python313Packages.tokenspeed-mla
- python313Packages.tokenspeed-mla-bin
- python313Packages.torch-memory-saver
- python313Packages.transformer-engine
- python313Packages.transformer-engine-jax
- python313Packages.transformer-engine-pytorch
- python314Packages.cuda-core
- python314Packages.cuda-tile
- python314Packages.deep-gemm
- python314Packages.flash-attn-3
- python314Packages.flash-attn
- python314Packages.flashinfer-python
- python314Packages.libmobility
- python314Packages.nccl4py
- python314Packages.nixl
- python314Packages.numba-cuda
- python314Packages.nvmath-python
- python314Packages.tokenspeed-mla
- python314Packages.tokenspeed-mla-bin
- python314Packages.torch-memory-saver
- python314Packages.transformer-engine-pytorch

  ❌ 11 packages failed to build:

- haskellPackages.cusolver
- haskellPackages.cusparse
- haskellPackages.libnvvm
- haskellPackages.nvvm
- julia (julia-stable, julia_112)
- julia_110
- haskellPackages.accelerate-llvm-ptx
- haskellPackages.cufft
- haskellPackages.cublas
- tests.cc-wrapper.supported
- xpraWithNvenc

  ✅ 175 packages built:

- cudaPackages.cuda_sanitizer_api
- cudaPackages.cuquantum
- cudaPackages.fabricmanager
- cudaPackages.gdrcopy
- cudaPackages.imex
- cudaPackages.libcublas
- cudaPackages.cudnn-frontend
- cudaPackages.cutlass
- cudaPackages.libcufft
- cudatoolkit (cudaPackages.cudatoolkit)
- cudaPackages.libcurand
- cudaPackages.libcusolver
- cudaPackages.cuda_documentation
- cudaPackages.cuda_cuxxfilt
- cudaPackages.cuda_nvtx
- cudaPackages.cccl
- cudaPackages.cuda_cudart
- cudaPackages.libcusparse
- cudaPackages.libcusparse_lt
- cudaPackages.libnpp_plus
- cudaPackages.libnvfatbin
- cudaPackages.libnvjitlink
- cudaPackages.libnvjpeg
- cudaPackages.libnvjpeg_2k
- cudaPackages.libnpp
- cudaPackages.libnvtiff
- cudaPackages.libcutensor
- cudaPackages.cuda_nvml_dev
- cudaPackages.backendStdenv
- cudaPackages.cudnn
- cudaPackages.nvidia_fs
- cudaPackages.nvpl_blas
- cudaPackages.nvpl_common
- cudaPackages.nvpl_fft
- cudaPackages.nvpl_lapack
- cudaPackages.nvpl_rand
- cudaPackages.nvpl_scalapack
- cudaPackages.nvpl_sparse
- cudaPackages.nvpl_tensor
- cudaPackages.cuda_profiler_api
- cudaPackages.setupCudaHook
- cudaPackages.saxpy (tests.cuda.cudaPackages.saxpy, tests.cuda.cudaPackages_12.saxpy, tests.cuda.cudaPackages_12_9.saxpy)
- cudaPackages.cuda_nvrtc
- cudaPackages.cuda_nvprune
- cudaPackages.nvcomp
- cudaPackages.cuda_nvcc
- cudaPackages.cuda_nvdisasm
- gcc14
- gcc14Stdenv
- gccgo14
- gfortran14
- cudaPackages.cuda_gdb
- cudaPackages.cuda_cupti
- cudaPackages.cuda_cuobjdump
- cuda-oxide
- djgpp (djgpp_i586)
- djgpp_i686
- cudaPackages.cuda-samples
- coreboot-toolchain.ppc64
- coreboot-toolchain.arm
- coreboot-toolchain.riscv
- coreboot-toolchain.x64
- gnat14 (gnat14Packages.gnat)
- gnat14Packages.gnatcoll-core
- gnat14Packages.gnatcoll-cpp
- gnat14Packages.gnatcoll-db2ada
- gnat14Packages.gnatcoll-gmp
- gnat14Packages.gnatcoll-iconv
- gnat14Packages.gnatcoll-lzma
- gnat14Packages.gnatcoll-omp
- gnat14Packages.gnatcoll-postgres
- gnat14Packages.gnatcoll-python3
- gnat14Packages.gnatcoll-readline
- gnat14Packages.gnatcoll-sql
- gnat14Packages.gnatcoll-sqlite
- gnat14Packages.gnatcoll-syslog
- gnat14Packages.gnatcoll-xref
- gnat14Packages.gnatcoll-zlib
- gnat14Packages.gnatinspect
- faissWithCuda
- coreboot-toolchain.aarch64
- gnat14Packages.gprbuild
- gnat14Packages.gprbuild-boot
- gnat14Packages.xmlada
- cudaPackages.libcufile
- gnat14Packages.gpr2
- coreboot-toolchain.i386
- cudaPackages.libcublasmp
- cudaPackages.libcudss
- cuneiform
- cudaPackages.libcusolvermp
- gnat14Packages.gnatprove
- anytype
- julia_111
- cudaPackages.nccl
- libpqxx
- cudaPackages.nccl-ep
- cudaPackages.nccl-tests
- miranda
- procmail
- cudaPackages.libnvshmem
- magma-cuda-static
- ollama-cuda
- haskellPackages.cuda
- prometheus-dcgm-exporter
- anytype-heart
- llama-cpp-cuda
- python313Packages.jax-cuda12-pjrt
- python313Packages.cupy
- python313Packages.cuda-bindings
- python313Packages.nvidia-cutlass-dsl
- python313Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.gpu-rir
- protoc-gen-js
- dcgm
- python313Packages.numbaWithCuda
- python313Packages.triton-bin
- python313Packages.pycuda
- python314Packages.cuda-bindings
- gimp2Plugins.fourier
- gromacsCudaMpi
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.numbaWithCuda
- python314Packages.gpu-rir
- gimp2Plugins.lqrPlugin
- gimp2Plugins.gimplensfun
- aws-ofi-nccl
- gimp2 (gimp2Plugins.gimp)
- python314Packages.nvidia-cutlass-dsl-libs-base
- python313Packages.nvidia-cudnn-frontend
- python314Packages.triton-bin
- python314Packages.nvidia-cutlass-dsl
- librealsenseWithCuda
- stable-diffusion-cpp-cuda
- tests.cc-wrapper.gccTests.gcc14Stdenv
- python314Packages.triton-cuda
- gimp2Plugins.farbfeld
- gimp2Plugins.bimp
- teyjus
- truecrack-cuda
- xgboostWithCuda
- xmrig-cuda
- xmrig-cuda-mo
- python314Packages.pycuda
- python314Packages.nvidia-cudnn-frontend
- python313Packages.jax-cuda12-plugin
- gimp2Plugins.waveletSharpen
- rootbar
- gimp2Plugins.texturize
- python314Packages.pyrealsense2WithCuda
- zynaddsubfx
- tests.cuda.cudaPackages_12_8.saxpy
- python313Packages.triton-cuda
- gimp2-with-plugins
- opensplatWithCuda
- gimp2Plugins.lightning
- python314Packages.cupy
- gimp2Plugins.gmic
- python313Packages.pyrealsense2WithCuda
- python314Packages.nvidia-cutlass
- isabelle
- cudaPackages.nsight_compute
- hydra
- colmapWithCuda
- python314Packages.torchWithCuda
- python313Packages.torchWithCuda
- cudaPackages.nsight_systems
- python313Packages.nvidia-cutlass
- tlaps
- isabelle-components.isabelle-linter
- python314Packages.flash-attn-4
- python314Packages.quack-kernels
- python313Packages.flash-attn-4
- python313Packages.quack-kernels

---

Error logs: `aarch64-linux`

haskellPackages.cusparse
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
185 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:192:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
192 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.libnvvm
<pre>/nix/store/9dmz4cd29m0flpvjxq2j1bzqjv17wh03-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/8pp8i1aa87w7g7il3k54a348fwpg51ph-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/z2qkl46kv87zcs2sfwfjgc75nq0hbzhf-gcc-wrapper-15.3.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/9dmz4cd29m0flpvjxq2j1bzqjv17wh03-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.46 found on system at:
/nix/store/z2qkl46kv87zcs2sfwfjgc75nq0hbzhf-gcc-wrapper-15.3.0/bin/strip
Using tar found on system at:
/nix/store/fkj1d0n3il4r85d52446sc5q0n3a5393-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) header file: nvvm.h
* Missing (or bad) C library: nvvm
If the header file does exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run configure with the verbosity flag -v3 to see the error messages.
</pre>

haskellPackages.nvvm
<pre>        Actual: String
    • In the expression: &quot;chs&quot;
      In the first argument of ‘(:)’, namely ‘(&quot;chs&quot;, pp_c2hs)’
      In the expression:
        (&quot;chs&quot;, pp_c2hs) : filter (\ x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                  ^^^^^

Setup.hs:109:75: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘[Char]’ with ‘Suffix’
      Expected: Suffix
        Actual: String
    • In the second argument of ‘(/=)’, namely ‘&quot;chs&quot;’
      In the expression: fst x /= &quot;chs&quot;
      In the first argument of ‘filter’, namely ‘(\ x -&gt; fst x /= &quot;chs&quot;)’
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                                                           ^^^^^
</pre>

julia
<pre>  Closest candidates are:
    +(::Any, ::Any, !Matched::Any, !Matched::Any...)
     @ Base operators.jl:642
    +(!Matched::Complex{Bool}, ::Real)
     @ Base complex.jl:323
    +(!Matched::BigInt, ::Union{Int16, Int32, Int64, Int8})
     @ Base gmp.jl:556
    ...

  Stacktrace:
   [1] top-level scope
     @ /nix/store/bf2mpx6m7yw3lb9s56ciiiml57j7cyfx-julia-1.12.7/share/julia/stdlib/v1.12/Profile/test/runtests.jl:204
   [2] macro expansion
     @ /nix/store/bf2mpx6m7yw3lb9s56ciiiml57j7cyfx-julia-1.12.7/share/julia/stdlib/v1.12/Test/src/Test.jl:1777 [inlined]
   [3] macro expansion
     @ /nix/store/bf2mpx6m7yw3lb9s56ciiiml57j7cyfx-julia-1.12.7/share/julia/stdlib/v1.12/Profile/test/runtests.jl:218 [inlined]
   [4] macro expansion
     @ /nix/store/bf2mpx6m7yw3lb9s56ciiiml57j7cyfx-julia-1.12.7/share/julia/stdlib/v1.12/Test/src/Test.jl:677 [inlined]
ERROR: LoadError: Test run finished with errors
in expression starting at /nix/store/bf2mpx6m7yw3lb9s56ciiiml57j7cyfx-julia-1.12.7/share/julia/test/runtests.jl:103</pre>

julia_110
<pre>  Closest candidates are:
    +(::Any, ::Any, !Matched::Any, !Matched::Any...)
     @ Base operators.jl:587
    +(!Matched::BigInt, ::Union{Int16, Int32, Int64, Int8})
     @ Base gmp.jl:555
    +(!Matched::Base.CoreLogging.LogLevel, ::Integer)
     @ Base logging.jl:133
    ...

  Stacktrace:
   [1] macro expansion
     @ /nix/store/5a71rvvajwnxdy6g8ppqbghx698vrgr1-julia-1.10.12/share/julia/stdlib/v1.10/Test/src/Test.jl:670 [inlined]
   [2] macro expansion
     @ /nix/store/5a71rvvajwnxdy6g8ppqbghx698vrgr1-julia-1.10.12/share/julia/stdlib/v1.10/Profile/test/runtests.jl:176 [inlined]
   [3] macro expansion
     @ /nix/store/5a71rvvajwnxdy6g8ppqbghx698vrgr1-julia-1.10.12/share/julia/stdlib/v1.10/Test/src/Test.jl:1582 [inlined]
   [4] top-level scope
     @ /nix/store/5a71rvvajwnxdy6g8ppqbghx698vrgr1-julia-1.10.12/share/julia/stdlib/v1.10/Profile/test/runtests.jl:162
ERROR: LoadError: Test run finished with errors
in expression starting at /nix/store/5a71rvvajwnxdy6g8ppqbghx698vrgr1-julia-1.10.12/share/julia/test/runtests.jl:99</pre>

haskellPackages.accelerate-llvm-ptx
<pre>[1 of 2] Compiling Data.Array.Accelerate.LLVM.PTX.NoFib.RunQ ( test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs, dist/build/nofib-llvm-ptx/nofib-llvm-ptx-tmp/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.o )
test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs:29:15: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    • Exception when trying to run compile-time code:

*** Internal error in package accelerate ***
*** Please submit a bug report at https://github.com/AccelerateHS/accelerate/issues

CUDA Exception: no CUDA-capable device is detected
CallStack (from HasCallStack):
  internalError: Data.Array.Accelerate.LLVM.PTX.State:55:9

      Code: (GPU.runQ
               $ \ a -&gt; A.sum (A.map (+ 1) (a :: GPU.Acc (A.Vector Int))))
    • In the untyped splice:
        $(GPU.runQ
            $ \ a -&gt; A.sum (A.map (+ 1) (a :: A.Acc (A.Vector Int))))
   |
29 |       !prog = $(GPU.runQ $ \a -&gt; A.sum (A.map (+1) (a :: A.Acc (A.Vector Int))))
   |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cufft
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
215 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:222:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
222 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cublas
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
189 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:196:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
196 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

xpraWithNvenc
<pre>
/nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/6rgkfqr5mcjr39irv7wlbhfih2r5s2nl-glibc-2.42-84-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
