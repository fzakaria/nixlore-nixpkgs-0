From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_{18,19}: fix build with gcc15
Date: Sun, 28 Sep 2025 03:24:05 +0000
Message-ID: <446556.c3342232752@nixpkgs.nixlore.dev>
In-Reply-To: <446556@nixpkgs.nixlore.dev>
References: <446556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446556#issuecomment-3342232752
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446556`
Commit: `1d028d4d7c25f27b8c8d5a5f9ecb8b5d11ef932e`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- apfelgrid
- applgrid
- kapitonov-plugins-pack
- sambamba
- wasmer
- xfitter

  :white_check_mark: 259 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- ante
- blender-hip
- btdu
- c2ffi
- cargo-lambda
- cheesecutter
- clang_18 (llvmPackages_18.clang, llvmPackages_18.libstdcxxClang)
- clasp-common-lisp
- cling
- creduce
- dscanner
- dstep
- dt
- dtools
- dub
- dubBuildHook
- dubCheckHook
- faust (faust2)
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- gtkd
- guitarix
- hepmc3
- herwig
- hevi
- inochi-creator
- inochi-session
- ldc
- ldc.include
- literate
- llama-cpp-rocm
- lld_18 (llvmPackages_18.lld)
- lld_18.dev (llvmPackages_18.lld.dev)
- lld_18.lib (llvmPackages_18.lld.lib)
- lldb_18 (llvmPackages_18.lldb)
- lldb_18.dev (llvmPackages_18.lldb.dev)
- llvmPackages.mlir (llvmPackages_19.mlir)
- llvmPackages.mlir.dev (llvmPackages_19.mlir.dev)
- llvmPackages_18.bintools
- llvmPackages_18.bintools-unwrapped
- llvmPackages_18.bintoolsNoLibc
- llvmPackages_18.clang-manpages
- llvmPackages_18.clang-manpages.debug
- llvmPackages_18.clang-tools
- llvmPackages_18.libclang (llvmPackages_18.clang-unwrapped)
- llvmPackages_18.libclang.debug (llvmPackages_18.clang-unwrapped.debug)
- llvmPackages_18.libclang.dev (llvmPackages_18.clang-unwrapped.dev)
- llvmPackages_18.libclang.lib (llvmPackages_18.clang-unwrapped.lib)
- llvmPackages_18.libclang.python (llvmPackages_18.clang-unwrapped.python)
- llvmPackages_18.clangNoLibcNoRt (llvmPackages_18.clangNoCompilerRt)
- llvmPackages_18.clangNoCompilerRtWithLibc
- llvmPackages_18.clangNoLibc (llvmPackages_18.clangNoLibcWithBasicRt)
- llvmPackages_18.clangNoLibcxx (llvmPackages_18.clangWithLibcAndBasicRt)
- llvmPackages_18.clangUseLLVM
- llvmPackages_18.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_18.compiler-rt (llvmPackages_18.compiler-rt-libc)
- llvmPackages_18.compiler-rt.dev (llvmPackages_18.compiler-rt-libc.dev)
- llvmPackages_18.compiler-rt-no-libc
- llvmPackages_18.compiler-rt-no-libc.dev
- llvmPackages_18.libclc
- llvmPackages_18.libclc.dev
- llvmPackages_18.libcxx
- llvmPackages_18.libcxx.dev
- llvmPackages_18.libcxxClang
- llvmPackages_18.libcxxStdenv
- llvm_18 (llvmPackages_18.llvm)
- llvm_18.dev (llvmPackages_18.llvm.dev)
- llvm_18.lib (llvmPackages_18.llvm.lib)
- llvm_18.python (llvmPackages_18.llvm.python)
- llvmPackages_18.libunwind
- llvmPackages_18.libunwind.dev
- llvmPackages_18.lldb-manpages
- llvmPackages_18.lldbPlugins.llef
- llvmPackages_18.llvm-manpages
- llvmPackages_18.mlir
- llvmPackages_18.mlir.dev
- llvmPackages_18.openmp
- llvmPackages_18.openmp.dev
- llvmPackages_18.stdenv
- llvmPackages_18.tblgen
- luneta
- magma (magma-hip)
- magma.test (magma-hip.test)
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- minizign
- mooSpace
- ns-3
- odin
- ollama-rocm
- ols
- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist
- open-music-kontrollers.mephisto
- poop
- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresqlPackages.omnigres (postgresql17Packages.omnigres)
- postgresql18Packages.omnigres
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.root
- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- roc
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.aotriton.debug (rocmPackages_6.aotriton.debug)
- rocmPackages.ck4inductor (rocmPackages_6.ck4inductor)
- rocmPackages.ck4inductor.dist (rocmPackages_6.ck4inductor.dist)
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocmcxx, rocmPackages_6.clang, rocmPackages_6.llvm.clang, rocmPackages_6.llvm.rocmcxx)
- rocmPackages.clr (rocmPackages_6.clr)
- rocmPackages.clr.icd (rocmPackages_6.clr.icd)
- rocmPackages.composable_kernel (rocmPackages_6.composable_kernel)
- rocmPackages.half (rocmPackages_6.half)
- rocmPackages.hip-common (rocmPackages_6.hip-common)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipblas-common (rocmPackages_6.hipblas-common)
- rocmPackages.hipblaslt (rocmPackages_6.hipblaslt)
- rocmPackages.hipcc (rocmPackages_6.hipcc)
- rocmPackages.hipcub (rocmPackages_6.hipcub)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hipfort (rocmPackages_6.hipfort)
- rocmPackages.hipify (rocmPackages_6.hipify)
- rocmPackages.hiprand (rocmPackages_6.hiprand)
- rocmPackages.hiprt (rocmPackages_6.hiprt)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.hsa-amd-aqlprofile-bin (rocmPackages_6.hsa-amd-aqlprofile-bin)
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
- root
- root.debug
- rpcs3
- rund
- serve-d
- superhtml
- tambura
- terra
- terra.bin
- terra.dev
- terra.static
- tests.cc-wrapper.llvmTests.llvmPackages_18.clang
- tests.cc-wrapper.llvmTests.llvmPackages_18.libcxx
- tests.cc-wrapper.supported
- thepeg
- tilix
- titanion
- torus-trooper
- tuatara
- tumiki-fighters
- wayprompt
- xeus-cling
- yoda-with-root
- zf
- zig_0_13
- zig_0_13.doc
- zigimports
- zluda
- ztags

---

Error logs: `x86_64-linux`

applgrid
<pre>libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c combination.cxx  -fPIC -DPIC -o .libs/combination.o
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include  -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o lumi_pdf.lo lumi_pdf.cxx
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c lumi_pdf.cxx  -fPIC -DPIC -o .libs/lumi_pdf.o
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include  -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o SparseMatrix3d.lo SparseMatrix3d.cxx
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c SparseMatrix3d.cxx  -fPIC -DPIC -o .libs/SparseMatrix3d.o
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include  -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o hoppet_init.lo hoppet_init.cxx
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c hoppet_init.cxx  -fPIC -DPIC -o .libs/hoppet_init.o
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include  -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o TFileString.lo TFileString.cxx
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c TFileString.cxx  -fPIC -DPIC -o .libs/TFileString.o
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include  -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o TFileVector.lo TFileVector.cxx
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c TFileVector.cxx  -fPIC -DPIC -o .libs/TFileVector.o
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include  -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o integral.lo integral.cxx
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/qn67y6v5ylfp3vhdbjxbkmwyw5m3icvz-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -pthread -std=c++17 -m64 -I/nix/store/wn7wf5ccnvj4bvp7qzmmas1ik5rck6ma-root-6.36.04/include -I/nix/store/73g2dl98c4kxfrwh35g6smpik31d1zgk-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c integral.cxx  -fPIC -DPIC -o .libs/integral.o
rootcint -f TFileStringDict.cxx -c TFileString.h -I..
/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash: line 1: rootcint: command not found
make[2]: *** [Makefile:1030: TFileStringDict.cxx] Error 127
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

kapitonov-plugins-pack
<pre>/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.ro._ZTI11kpp_octaver[_ZTI11kpp_octaver]+0x0): undefined reference to `vtable for __cxxabiv1::__si_class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.ro._ZTIN5boost9exceptionE[_ZTIN5boost9exceptionE]+0x0): undefined reference to `vtable for __cxxabiv1::__class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.ro._ZTIN5boost16exception_detail10clone_baseE[_ZTIN5boost16exception_detail10clone_baseE]+0x0): undefined reference to `vtable for __cxxabiv1::__class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.ro._ZTIN5boost10wrapexceptISt12length_errorEE[_ZTIN5boost10wrapexceptISt12length_errorEE]+0x0): undefined reference to `vtable for __cxxabiv1::__vmi_class_type_info&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.ro._ZTIN5boost10wrapexceptISt12length_errorEE[_ZTIN5boost10wrapexceptISt12length_errorEE]+0x28): undefined reference to `typeinfo for std::length_error&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.ro._ZTVN5boost10wrapexceptISt12length_errorEE[_ZTVN5boost10wrapexceptISt12length_errorEE]+0x50): undefined reference to `std::logic_error::what() const&#x27;
/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: LV2/libkpp_octaver_dsp.a.p/meson-generated_kpp_octaver_dsp.cpp.o:(.data.rel.local.DW.ref.__gxx_personality_v0[DW.ref.__gxx_personality_v0]+0x0): undefined reference to `__gxx_personality_v0&#x27;
collect2: error: ld returned 1 exit status
[40/53] Compiling C++ object LV2/libkpp_single2humbucker_dsp.a.p/meson-generated_kpp_single2humbucker_dsp.cpp.o
[41/53] Compiling C++ object LADSPA/kpp_distruction.so.p/meson-generated_kpp_distruction_dsp.cpp.o
LADSPA/kpp_distruction.so.p/kpp_distruction_dsp.cpp:2757:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2757 | struct FAUST_API UI;
      |                  ^~
LADSPA/kpp_distruction.so.p/kpp_distruction_dsp.cpp:2758:18: warning: type attributes ignored after type is already defined [-Wattributes]
 2758 | struct FAUST_API Meta;
      |                  ^~~~
[42/53] Compiling C++ object LV2/libkpp_deadgate_dsp.a.p/meson-generated_kpp_deadgate_dsp.cpp.o
[43/53] Compiling C++ object LV2/libkpp_fuzz_dsp.a.p/meson-generated_kpp_fuzz_dsp.cpp.o
[44/53] Compiling C++ object LV2/libkpp_distruction_dsp.a.p/meson-generated_kpp_distruction_dsp.cpp.o
ninja: build stopped: subcommand failed.</pre>

sambamba
<pre>                   ^
BioD/contrib/undead/stream.d(1119): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
  void write(cfloat x) { writeExact(&amp;x, x.sizeof); }
                    ^
BioD/contrib/undead/stream.d(1120): Deprecation: use of complex type `cdouble` is deprecated, use `std.complex.Complex!(double)` instead
  void write(cdouble x) { writeExact(&amp;x, x.sizeof); }
                     ^
BioD/contrib/undead/stream.d(1121): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
  void write(creal x) { writeExact(&amp;x, x.sizeof); }
                   ^
BioD/contrib/undead/doformat.d(494): Deprecation: use of complex type `creal` is deprecated, use `std.complex.Complex!(real)` instead
        creal vcreal;
              ^
BioD/contrib/undead/doformat.d(449): Deprecation: use of complex type `cfloat` is deprecated, use `std.complex.Complex!(float)` instead
        return *cast(T*)skipArg(typeid(T));
                                ^
BioD/bio/core/utils/stream.d(32): Error: switch case fallthrough - use &#x27;goto case;&#x27; if intended
        case &quot;w&quot;, &quot;wb&quot;:
        ^
make: *** [Makefile:98: singleobj] Error 1</pre>

wasmer
<pre>    |            ^^^^^^^^^^
...
141 |     pub fn with_version(self, version: impl Into&lt;String&gt;) -&gt; Self {
    |            ^^^^^^^^^^^^

warning: `wasmer-wasix` (lib) generated 13 warnings
warning: `wasmer-cli` (lib) generated 2 warnings
error: linking with `/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/cc&quot; &quot;-m64&quot; &quot;/build/rustcIsPamA/symbols.o&quot; &quot;&lt;2 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/{libwasmer_cli-a6b006124ae91463.rlib,liblzma_rs-6e04ce4d680640da.rlib,libcrc-68ef54765a622d8b.rlib,libcrc_catalog-bcdde2ca8ea23736.rlib,libwasmer_compiler_cranelift-80964b51b05435f9.rlib,libitertools-569d22f460ffce6a.rlib,libcranelift_frontend-339fe232c32c0072.rlib,libcranelift_codegen-e48f5d2bdb84a087.rlib,libcranelift_codegen_shared-0d67317365c87fd1.rlib,libregalloc2-525a7161cda9ed42.rlib,libslice_group_by-f5add2d7a78ffe17.rlib,libhashbrown-000a7f53a771fe29.rlib,librustc_hash-ae878d07204a94e0.rlib,libcranelift_control-29c6481ed9cb3d7e.rlib,libarbitrary-21e2c0dd4de2ef99.rlib,libcranelift_bforest-583d0b9bea287132.rlib,libcranelift_entity-d31d9e889defb472.rlib,libcranelift_bitset-d8ce7b317f35dd00.rlib,libwasmer_compiler_singlepass-63c3903a3eb2a633.rlib,libdynasmrt-c93b39f22a2d6bde.rlib,libmemmap2-345a6bee821f2057.rlib,libgimli-636823f3e4083d70.rlib,libfallible_iterator-c1fd330a502ee44e.rlib,libtoml-02cb0fb2a8c24d50.rlib,libdirs-5299a45765b6cd57.rlib,libdirs_sys-504df4df1ed3c0f1.rlib,libpathdiff-328e659b8b7d7972.rlib,libopener-d205438c49fae9c0.rlib,libdotenvy-a017544066c98a9b.rlib,libhumantime-91539900c925bfeb.rlib,libzip-065da28e92287f41.rlib,libzopfli-b799b09bb02f720e.rlib,libsimd_adler32-16b1920151f09cad.rlib,liblockfree_object_pool-32f4791cdc30003f.rlib,libwasmer_compiler_llvm-13a4b0d4a21c67d8.rlib,libobject-f8d61e82cc6cb5e3.rlib,libitertools-09a6eea21f8c560b.rlib,librayon-eddd8788cfc8da64.rlib,librayon_core-1813f044a75b657c.rlib,libinkwell-4eeb78f852787fb1.rlib,libllvm_sys-2bda833341e8ec0b.rlib,libtracing_subscriber-8ad3c4df8b5baee3.rlib,libtracing_serde-29d23a0a33c41c1c.rlib,libnu_ansi_term-44d213eee0c6e84b.rlib,liboverload-90c1422fab1405fa.rlib,libsharded_slab-163fb390f998c508.rlib,libmatchers-021c2f20ca687c9a.rlib,libregex_automata-9d06c4ec1de901d1.rlib,libregex_syntax-5f695880e2b7a880.rlib,libregex-dc115068e158f24f.rlib,libthread_local-41852770163b0948.rlib,libtracing_log-45477dcac0cf4fbb.rlib,libwasmer_wast-055dd5c48afffe15.rlib,libindicatif-5dc04b2c8c07e65a.rlib,libportable_atomic-e4a846944e171575.rlib,libnumber_prefix-2f9dc31c649f3c2b.rlib,libwasmer_wasix-f9631ad8d9a78ef1.rlib,libwaker_fn-b7c49c67871cfbe5.rlib,librusty_pool-eed3a986f7b307d8.rlib,libnum_cpus-86c5ba0804f45ceb.rlib,libcrossbeam_channel-1da0644dcc1bb79f.rlib,libweezl-ac095cd489158007.rlib,libblake3-bb322cfcdaf8b0c6.rlib,libconstant_time_eq-ab66b5c818e0d9b4.rlib,libarrayvec-08a375efd2996a36.rlib,libarrayref-456a3f770e351c58.rlib,libheapless-d1526ca451ce2b6a.rlib,libhash32-c2f7ddef917ca244.rlib,libtermios-a22cfdac170b5b1e.rlib,libterminal_size-5529423297c86834.rlib,libcooked_waker-984fd29d27faa5b7.rlib,libpetgraph-0a5bf82fa79d317d.rlib,libfixedbitset-44d66078f58f11e1.rlib,libtower_http-3e51f9a88351b2ee.rlib,libtokio_stream-1fd03df60a0cbac9.rlib,libtower-bce7fde729f6982c.rlib,libtower_layer-b7ae5a6f695364b2.rlib,libwcgi_host-a843b7029ba92aad.rlib,libwcgi-384ecb6b364ea015.rlib,libhttp_serde-7f7549398bb013d4.rlib,libwasmer_journal-bd398f1d462c531d.rlib,liblz4_flex-1a74920fe809865d.rlib,libvirtual_net-ac30e358da345f52.rlib,libhyper_tungstenite-516c0eb8154dc5e8.rlib,libtokio_tungstenite-abd8eb120ceee48e.rlib,libtungstenite-70f21fedb6a5c758.rlib,libsmoltcp-7ef29fa11a3d92f0.rlib,libmanaged-f35b498ceb6e2913.rlib,libiprange-ac54afd5a71a48cc.rlib,libvirtual_mio-eb2f73e6da005aaa.rlib,libtokio_serde-ed2a4de0e51bde99.rlib,librmp_serde-43271e6a9c831f96.rlib,librmp-1251c57834479dbc.rlib,libnum_traits-f9bfe6c20b8e14ab.rlib,libserde_cbor-ac89c087a2aedcc0.rlib,libhalf-c80125313c7475d8.rlib,libbincode-2e5e4160114632a5.rlib,liblinked_hash_set-f2be73c2d6dfd996.rlib,liblinked_hash_map-56db063775367a40.rlib,libwasmer_wasix_types-9c433b44bf61772e.rlib,libwai_bindgen_rust-1d10347ee0337428.rlib,libnum_enum-46b53979fb243d43.rlib,libvirtual_fs-9729d619d003a4dc.rlib,libfs_extra-3f39471b1cf6a695.rlib,libdunce-7b690d4fe0844191.rlib,libderive_more-bcc7627f52d9c120.rlib,libreplace_with-a55241f26be85849.rlib,libcargo_metadata-df6cc8e54ec3e586.rlib,libcargo_platform-31e76c6e1a259bc4.rlib,libcamino-e1fd192a0ef2a12c.rlib,libclap_mangen-735e1e4cc6ab3feb.rlib,libroff-93131898d643206e.rlib,libclap_complete-1eabf209d79003d1.rlib,libwasmer-2f6682ff4586f084.rlib,libwat-5677175805302d26.rlib,libwast-8086c5de658ab7e4.rlib,libwasm_encoder-4592b56d17acfcfc.rlib,libbumpalo-6ac8792bda91365a.rlib,libwasmer_compiler-191acf45351e66d7.rlib,libwasmparser-45fac9a8fdc73fc2.rlib,libself_cell-df86f10ba5ffd50d.rlib,libtarget_lexicon-b87f0ba76aef5c21.rlib,libobject-0bd68a0d40fe0fb5.rlib,libruzstd-6c73ac8b3d438a25.rlib,libtwox_hash-f386ead1bef32145.rlib,libenumset-1cb5fb78c5d58884.rlib,libwasmer_vm-53c3d132650855db.rlib,libcrossbeam_queue-f3ca1b346552694a.rlib,libregion-b6060bdbf499c844.rlib,libbitflags-a51847b0f8cf469c.rlib,libcorosensei-3a258b1e71af30ab.rlib,libbacktrace-c09de5138c783cb6.rlib,libobject-040289bf1fcd9320.rlib,libaddr2line-1744485f032b2bc6.rlib,libgimli-d583e598bd655e48.rlib,librustc_demangle-dab2db872017d42d.rlib,libdashmap-c3355469b3aa39a7.rlib,libmemoffset-d07a05691c98eb2d.rlib,libwasmer_types-319805099520fd31.rlib,libxxhash_rust-2db1e4d91374999c.rlib,libmore_asserts-f7a4a9624596168a.rlib,libenum_iterator-3a2c0d4e32c47316.rlib,librkyv-2f8064bda666286c.rlib,libhashbrown-452589a987d6a64b.rlib,libahash-ad0ec46f62092b28.rlib,librend-dc020ce5302a7f50.rlib,libmunge-ce4987f283bbfba1.rlib,libbytecheck-9502764c64de2e6c.rlib,libsimdutf8-9552282e50552912.rlib,librancor-e0e77fad7b2c71ac.rlib,libptr_meta-83c9b37660f85333.rlib,libunix_mode-5e755fc3cd49a195.rlib,libcomfy_table-a28dfbb05c0e6032.rlib,libstrum-6014127be6808f67.rlib,libcrossterm-61927bf091335d1c.rlib,libparking_lot-a931a9ebd7b5b389.rlib,libparking_lot_core-e8b6b9a7001dde20.rlib,libis_terminal-63ef344c84b4a304.rlib,libdialoguer-9b67424657afc36b.rlib,libshell_words-0d83361fb00bcd4d.rlib,libconsole-ec927b41870c4ffe.rlib,libunicode_width-c45db73fccd20e48.rlib,libcolored-dafe0342a06deb89.rlib,liblazy_static-911b089dab29b2c3.rlib,libwasmer_backend_api-2a43825e3ddced96.rlib,libharsh-be22c143acc506a0.rlib,libserde_path_to_error-92da0fd9eccc58f3.rlib,libgraphql_ws_client-454775cccd733a20.rlib,libfutures_timer-fd5f6a314933427b.rlib,libasync_channel-64c34fc38f7adde3.rlib,libevent_listener_strategy-249b25fb0abcc25a.rlib,libevent_listener-d3e15817bcb297c2.rlib,libconcurrent_queue-69aeacf6e542f5d9.rlib,libfutures_lite-0d515790996ef4a6.rlib,libparking-3e89729b8e8dca89.rlib,libasync_tungstenite-3d83abc6f77ea50f.rlib,librustls_native_certs-c69d6015f1e76d16.rlib,libopenssl_probe-c291db814a8539a2.rlib,libtungstenite-2bf04611b2b28918.rlib,libdata_encoding-a9ad74301cb99984.rlib,librand-982bab2469398fe5.rlib,librand_chacha-7d5b0df11d0d0b99.rlib,libppv_lite86-15251bf5f97a37a4.rlib,libzerocopy-3636d360b1d7e8c0.rlib,librand_core-135fccc00405c87c.rlib,libutf8-14d9d6f4bba59088.rlib,libbyteorder-dbdcc76ce323e494.rlib,libsha1-e64fe9f093e6dbd8.rlib,libwasmer_package-15eff9c92ecd5c71.rlib,libtempfile-0ea9c14d2ab45e91.rlib,libfastrand-067576f6519a1760.rlib,libtar-138450cd56e0ea5e.rlib,libxattr-7a1850c9759972c7.rlib,librustix-efde410761db6fac.rlib,libbitflags-1c6ec5e55aac68a4.rlib,liblinux_raw_sys-44d28b10bd42a373.rlib,libfiletime-e4ce6cedfc40e907.rlib,libwebc-6fcdc391ce4b3fb0.rlib,libignore-1371248199a1770e.rlib,libwalkdir-c231a33bdacf6af1.rlib,libsame_file-53b3c83fff1108af.rlib,libcrossbeam_deque-219f022adea3692a.rlib,libcrossbeam_epoch-b64b38a048d0177a.rlib,libcrossbeam_utils-46a3a30cd5cab165.rlib,libglobset-ebf99269d778730d.rlib,libbstr-6287a2eaa6bcb012.rlib,libregex_automata-8caae92d771376ea.rlib,libregex_syntax-a2daf5f6fca21d63.rlib,libaho_corasick-5244896cb70f87a8.rlib,libleb128-9da19e2a2dc8a009.rlib,libpath_clean-152325902dfe956e.rlib,liblexical_sort-bfde60a9031492c7.rlib,libany_ascii-96cb29debc92c5a8.rlib,libshared_buffer-fef65a1fb4f0a349.rlib,libmemmap2-b32628c75b1d7bda.rlib,libsha2-a9cb0d2d1c99ccb8.rlib,libcpufeatures-a2f90203d3218974.rlib,libdigest-705a7694873488aa.rlib,libblock_buffer-2d26e2e42e8c7014.rlib,libcrypto_common-9ad6412a501b0167.rlib,libgeneric_array-41f1a42067492a5b.rlib,libtypenum-d4d55588ca73b900.rlib,libindexmap-f66d219744620853.rlib,libhashbrown-89e9c25463300404.rlib,libwasmer_config-05de8f4bd8408ec6.rlib,libtoml-e5078f3c747324cd.rlib,libtoml_edit-27c4241de380e761.rlib,libserde_spanned-b9604b60b62ca507.rlib,libwinnow-975336c1a3d394f1.rlib,libtoml_datetime-46341d581f7cc8ae.rlib,libciborium-06d4037025841ed5.rlib,libciborium_ll-f322867a780f1bb8.rlib,libhalf-ff6242e6b3ac6424.rlib,libciborium_io-7494fdc3f30d2b37.rlib,libhex-d3ae51d22fb71e60.rlib,libserde_yml-a0c2d439da29130b.rlib,liblibyml-75a993c5a8f45330.rlib,libderive_builder-616f53e3a71c5b45.rlib,libschemars-cbfba29454824abd.rlib,libdyn_clone-010670146026e626.rlib,libindexmap-724b8688e745be3d.rlib,libequivalent-c222d4439d5fbf49.rlib,libhashbrown-5e41bf7624cfcb73.rlib,libsemver-41469350f899ab03.rlib,libbytesize-683e90d7c6d2ec1a.rlib,libtime-1d36dfafb8d2fd96.rlib,libtime_core-779d82cbf02742b6.rlib,libnum_conv-ab1604813b1d38af.rlib,libderanged-ab70a65b8c6f3216.rlib,libpowerfmt-5d682e13da0f14b6.rlib,libmerge_streams-8c911df07d7422e3.rlib,libpin_project-637f7ca4085940ce.rlib,libfutures-62c6155dcaee69ea.rlib,libfutures_executor-b5f7cb23b7c5d7ec.rlib,libcynic-d95e3fc47774da24.rlib,libreqwest-b853f794e216e827.rlib,libsync_wrapper-45a4e02ad366461c.rlib,libbase64-5b44f7a7db8d6883.rlib,librustls_pemfile-023b3fe390595c6e.rlib,libipnet-09350b51b62655f1.rlib,libtokio_socks-ca1d042dcd5363b7.rlib,libeither-1db4da74e326c85d.rlib,libhyper_rustls-b011d20ec827d41e.rlib,libwebpki_roots-4833d1fa59894df4.rlib,libtokio_rustls-5d2b31872547d7be.rlib,librustls-a462e6560139d6a5.rlib,libsubtle-e622f1d90c7a13b9.rlib,libwebpki-dc491dab22f8dd2e.rlib,libring-18effea57b3051f9.rlib,libgetrandom-ffe101c096d556dc.rlib,libspin-61a81c44828d0806.rlib,liblock_api-cd6515be66754f29.rlib,libscopeguard-768d9838f8734241.rlib,libuntrusted-4a2c4bb3c5adb670.rlib,libzeroize-07b5714e1d79c8e0.rlib,librustls_pki_types-5cd34c01596db065.rlib,libserde_urlencoded-8f616832464adba6.rlib,libserde_json-2fab3186b6e24c87.rlib,libryu-8f131f2c46ea7ef8.rlib,libmime_guess-2392075af89e0f23.rlib,libunicase-64d22f3524cbb2f3.rlib,libmime-f33d8c3b96008687.rlib,libasync_compression-5ff3abde2855bc0b.rlib,libflate2-21d725f6e77861c0.rlib,libminiz_oxide-dd9b116b0c1be1ce.rlib,libadler2-2d271f3e12285040.rlib,libcrc32fast-33017bc9ff77036c.rlib,libcfg_if-d4b1c849b2c6d021.rlib,libhyper_util-91eb0f8a1084cbf0.rlib,libtower_service-8f6ced1ffbad54e8.rlib,libtracing-08b212584af15860.rlib,libtracing_core-5e3cc19ed1c2b970.rlib,libonce_cell-89765c45bf1c91c0.rlib,libhyper-f0012b78b936768f.rlib,libwant-a840e0005d3685a0.rlib,libtry_lock-51cdb2301bfc0cdd.rlib,libhttparse-2d3e40a9aa25b310.rlib,libhttpdate-619468bc62257b86.rlib,libtokio_util-3fc82f2da05771d1.rlib,libtokio-5c7f7351d5deae96.rlib,libsignal_hook_registry-8990c9b8b978396b.rlib,libsocket2-33ca96ff4f312342.rlib,libmio-2fb0f33cebcd5a81.rlib,liblibc-1ea1e6df6b971b6e.rlib,libhttp_body_util-eec56bb57f15ab34.rlib,libhttp_body-e2d27cbc71d11188.rlib,liblog-042285564786d385.rlib,libfutures_util-52770b4fc8dc98bd.rlib,libmemchr-a9263e513b09a58a.rlib,libfutures_io-4831f984af64cb35.rlib,libslab-4e4e7ea8b3619dfc.rlib,libfutures_channel-84b06b5b0cbf74b4.rlib,libpin_project_lite-14ebe40a04592e66.rlib,libfutures_sink-e19abaac8c59ef14.rlib,libfutures_task-1540574501865a83.rlib,libpin_utils-6d1430061e2a2c5d.rlib,libfutures_core-7da4895c78826f9a.rlib,liburl-92564f6ced6ffb7d.rlib,libidna-3fd523dce46af901.rlib,libidna_adapter-0e9c9e2b4f214a50.rlib,libicu_normalizer-9d70fe89b5404e89.rlib,libicu_normalizer_data-a62f4ed4d28c92a9.rlib,libwrite16-39a8316f4292601f.rlib,libutf8_iter-4984703abe9eff8e.rlib,libutf16_iter-81740b6189b47c16.rlib,libsmallvec-9cb37df084bebdac.rlib,libicu_properties-13c0dce77f236abd.rlib,libicu_properties_data-eb8877e32bc0050c.rlib,libicu_locid_transform-e13523a1c69e4da4.rlib,libicu_locid_transform_data-1c29193c0ef9cb34.rlib,libicu_collections-3ca28682329fb3a7.rlib,libicu_provider-6212e551cdd7cf0e.rlib,libicu_locid-86c431035d2aa908.rlib,liblitemap-bf0b6c9979843c0a.rlib,libtinystr-9eabe1f3c96277df.rlib,libzerovec-399fbc6aeb3974de.rlib,libwriteable-fd705410b7be95ca.rlib,libyoke-445c0d52998542e6.rlib,libzerofrom-3650ace0dd5cdbd7.rlib,libstable_deref_trait-e423e05a7b2605e3.rlib,libform_urlencoded-f6bcc776912ef066.rlib,libpercent_encoding-63767fe8e752973a.rlib,libhttp-57c8f79fce467aa5.rlib,libitoa-cdc3b63cfba74c29.rlib,libbytes-8782ac9912ef9cf6.rlib,libfnv-f2e8a26a85fc958f.rlib,libthiserror-ad22854d8b338cb3.rlib,libref_cast-288fab8f2e2ca16a.rlib,libstatic_assertions-d15338b5bc4ca3cc.rlib,libserde-f88f54b1c41e31e7.rlib,libclap-1962c0be44c068a4.rlib,libclap_builder-a9f31093b252269b.rlib,libstrsim-bfa67e8eac08a77f.rlib,libanstream-01322372cb7ea2d6.rlib,libanstyle_query-b6fcf95c9c380adc.rlib,libis_terminal_polyfill-ca663c3026a9f79b.rlib,libcolorchoice-afe962866cdbaa78.rlib,libanstyle_parse-edf41947e7366919.rlib,libutf8parse-656bf41d9f3cda18.rlib,libclap_lex-520cabb5b813d342.rlib,libanstyle-c00b46a8adcf7c7b.rlib,libanyhow-2e587f0918342b3b.rlib}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,libcfg_if-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lffi&quot; &quot;-lrt&quot; &quot;-ldl&quot; &quot;-lm&quot; &quot;-lz&quot; &quot;-ltinfo&quot; &quot;-lxml2&quot; &quot;-lstdc++&quot; &quot;-lc&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/rustcIsPamA/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-744e2ba276c932d4/out&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/llvm-sys-c5156f7e2050c2ca/out&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-922503dfebe5ddc3/out&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-922503dfebe5ddc3/out&quot; &quot;-L&quot; &quot;/nix/store/0b87bzqrh06wsv9wmlk6p1y70blvqf20-llvm-18.1.8-lib/lib&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/wasmer-1a783f69722cdbf9&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-Wl,-O1&quot; &quot;-nodefaultlibs&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/wasmer_audit_data.o&quot; &quot;-Wl,--undefined=AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin/ld: /build/source/target/x86_64-unknown-linux-gnu/release/deps/libwasmer_vm-53c3d132650855db.rlib(wasmer_vm-53c3d132650855db.wasmer_vm.17827b387a2f323d-cgu.13.rcgu.o): in function `wasmer_vm::libcalls::function_pointer&#x27;:
          wasmer_vm.17827b387a2f323d-cgu.13:(.text._ZN9wasmer_vm8libcalls16function_pointer17h5c862d46cbba581eE+0x11f): undefined reference to `__rust_probestack&#x27;
          collect2: error: ld returned 1 exit status

  = note: some `extern` functions couldn&#x27;t be found; some native libraries may need to be installed or have their path specified
  = note: use the `-l` flag to specify native libraries to link
  = note: use the `cargo:rustc-link-lib` directive to specify the native libraries to link with Cargo (see https://doc.rust-lang.org/cargo/reference/build-scripts.html#rustc-link-lib)

error: could not compile `wasmer-cli` (bin &quot;wasmer&quot;) due to 1 previous error</pre>

---

Build failures seem unrelated, all fail on `master` too.
