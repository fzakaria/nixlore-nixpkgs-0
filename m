From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.finite-typelits: patch for QuickCheck 2.17
Date: Mon, 07 Dec 2026 15:10:49 +0000
Message-ID: <598796.c7486382544@nixpkgs.nixlore.dev>
In-Reply-To: <598796@nixpkgs.nixlore.dev>
References: <598796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598796#issuecomment-7486382544
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598796`
Commit: `08ba946655eb7cdf5922743a42b6fa1765bb1b43`

---
### `x86_64-linux`

  ⏩ 58 packages marked as broken and skipped:

- haskellPackages.Frames-beam
- haskellPackages.beam-newtype-field
- haskellPackages.beam-automigrate
- haskellPackages.beam-mysql
- haskellPackages.bludigon
- haskellPackages.brush-strokes
- haskellPackages.NTRU
- haskellPackages.brush-stroking
- haskellPackages.eigen-hhlo
- haskellPackages.elliptic-curve
- haskellPackages.essence-of-live-coding-gloss-example
- haskellPackages.essence-of-live-coding-pulse-example
- haskellPackages.bulletproofs
- haskellPackages.arithmetic-circuits
- haskellPackages.cleveland
- haskellPackages.finitary-derive
- haskellPackages.finitary-optics
- haskellPackages.galois-fft
- haskellPackages.galois-field
- haskellPackages.gargamelle-effect
- haskellPackages.goal-core
- haskellPackages.goal-geometry
- haskellPackages.goal-graphical
- haskellPackages.goal-probability
- haskellPackages.gtvm-hs
- haskellPackages.hamilton
- haskellPackages.gargamelle-persistence
- haskellPackages.hasktorch-zoo
- haskellPackages.hbayesian
- haskellPackages.gargamelle-workflow
- haskellPackages.hhlo
- haskellPackages.igrf
- haskellPackages.gachi-cli
- haskellPackages.imm
- haskellPackages.gachi-retrofit
- haskellPackages.indigo
- haskellPackages.keelung
- haskellPackages.lorentz
- haskellPackages.morley
- haskellPackages.morley-upgradeable
- haskellPackages.neural
- haskellPackages.pairing
- haskellPackages.poly
- haskellPackages.posable
- haskellPackages.preql
- haskellPackages.morley-client
- haskellPackages.nom
- haskellPackages.servant-util-beam-pg
- haskellPackages.taiwan-id
- haskellPackages.talash
- haskellPackages.tensor-safe
- haskellPackages.tesla
- haskellPackages.typson-beam
- haskellPackages.wireguard-hs
- haskellPackages.z85
- haskellPackages.tsweb
- haskellPackages.Shpadoinkle-examples
- haskellPackages.wikimusic-api

  ❌ 18 packages failed to build:

- haskellPackages.arrow-utils
- haskellPackages.cube-hs
- haskellPackages.dtmc
- haskellPackages.fir
- haskellPackages.beam-duckdb
- haskellPackages.hasktorch-CudaHashMap
- haskellPackages.heph-aligned-storable
- haskellPackages.ihaskell-dataframe
- haskellPackages.polytropos-beam
- haskellPackages.symplectic-chp
- haskellPackages.rhine
- haskellPackages.rhine-terminal
- haskellPackages.roc-id
- haskellPackages.wled-json
- haskellPackages.advent-of-code-api
- haskellPackages.rhine-gloss
- haskellPackages.rhine-bayes
- haskellPackages.rhine-bayes_1_8

  ✅ 29 packages built:

- blucontrol
- haskellPackages.blucontrol
- haskellPackages.acts
- haskellPackages.dataframe-hasktorch
- haskellPackages.bins
- haskellPackages.essence-of-live-coding
- haskellPackages.essence-of-live-coding-PortMidi
- haskellPackages.emd
- haskellPackages.essence-of-live-coding-quickcheck
- haskellPackages.finite-typelits
- haskellPackages.finitary
- haskellPackages.essence-of-live-coding-warp
- haskellPackages.beam-core
- haskellPackages.beam-migrate
- haskellPackages.beam-sqlite
- haskellPackages.hasktorch
- haskellPackages.beam-large-records
- haskellPackages.essence-of-live-coding-pulse
- haskellPackages.beam-postgres
- haskellPackages.essence-of-live-coding-vivid
- haskellPackages.hmatrix-vector-sized
- haskellPackages.hmatrix-backprop
- haskellPackages.vector-sized
- haskellPackages.simple-expr
- haskellPackages.hasmtlib
- haskellPackages.inf-backprop
- haskellPackages.strongweak
- haskellPackages.binrep-instances
- haskellPackages.essence-of-live-coding-gloss

---

Error logs: `x86_64-linux`

haskellPackages.arrow-utils
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: arrow-utils.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.DrJrNwjM6N/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.DrJrNwjM6N/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/d9iba4ksdhzlya6ly1fglsjsljl4znd4-arrow-utils-0.1.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/kxd8znj04ia8qwhw5q3zdj660irf024s-arrow-utils-0.1.2-doc/share/doc/arrow-utils-0.1.2 --with-gcc=gcc --package-db=/build/tmp.DrJrNwjM6N/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
Using Parsec parser
Configuring arrow-utils-0.1.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.0 &amp;&amp; &lt;2.16
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8487:Distribution.Simple.Configure
</pre>

haskellPackages.cube-hs
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: cube-hs.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.2b2FplEUsp/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.2b2FplEUsp/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/bk00cf4cddmz602cy874q0bp99vmxw6p-cube-hs-0.5.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/2870yrba0sl0jf79jdj5w3h3g8qsd68i-cube-hs-0.5.1.0-doc/share/doc/cube-hs-0.5.1.0 --with-gcc=gcc --package-db=/build/tmp.2b2FplEUsp/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
Using Parsec parser
Configuring cube-hs-0.5.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base &gt;=4.18.3.0 &amp;&amp; &lt;4.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8487:Distribution.Simple.Configure
</pre>

haskellPackages.dtmc
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: dtmc.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.M9JGmh3IOF/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.M9JGmh3IOF/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/fcbvm687g8d0zvnv6lvw90a2v8n3xwjz-dtmc-0.3.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/wq08yhkjajbfd5lcb6yx7z6yl3pcdv5z-dtmc-0.3.0.0-doc/share/doc/dtmc-0.3.0.0 --with-gcc=gcc --package-db=/build/tmp.M9JGmh3IOF/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
Using Parsec parser
Configuring dtmc-0.3.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.18 &amp;&amp; &lt;2.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8487:Distribution.Simple.Configure
</pre>

haskellPackages.fir
<pre>Building test suite &#x27;fir-tests&#x27; for fir-0.1.0.0...
[1 of 4] Compiling Test             ( test/Test.hs, dist/build/fir-tests/Test.o, dist/build/fir-tests/Test.dyn_o )
[2 of 4] Compiling Folders          ( test/Folders.hs, dist/build/fir-tests/Folders.o, dist/build/fir-tests/Folders.dyn_o )
[3 of 4] Compiling Tests            ( test/Tests.hs, dist/build/fir-tests/Tests.o, dist/build/fir-tests/Tests.dyn_o )
[4 of 4] Compiling CabalTests       ( test/CabalTests.hs, dist/build/fir-tests/CabalTests.o, dist/build/fir-tests/CabalTests.dyn_o )
[1 of 4] Compiling Test             ( test/Test.hs, dist/build/fir-tests/Test.p_o )
[2 of 4] Compiling Folders          ( test/Folders.hs, dist/build/fir-tests/Folders.p_o )
[3 of 4] Compiling Tests            ( test/Tests.hs, dist/build/fir-tests/Tests.p_o )
[4 of 4] Compiling CabalTests       ( test/CabalTests.hs, dist/build/fir-tests/CabalTests.p_o )
[1 of 1] Compiling Main             ( dist/build/fir-testsStub/fir-testsStub-tmp/fir-testsStub.hs, dist/build/fir-testsStub/fir-testsStub-tmp/Main.o )
[2 of 2] Linking dist/build/fir-testsStub/fir-testsStub
buildPhase completed in 1 minutes 9 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running 1 test suites...
Test suite fir-tests: RUNNING...

Test suite fir-tests: ERROR
Test suite logged to: dist/test/fir-0.1.0.0-fir-tests.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.hasktorch-CudaHashMap
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bgz4kmj3fl0d7i2dffliyqnv41rysk7d-hasktorch-CudaHashMap-0.1.1.0.tar.gz
source root is hasktorch-CudaHashMap-0.1.1.0
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;hasktorch-CudaHashMap-0.1.1.0/test/Main.hs&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: hasktorch-CudaHashMap.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.R6dF8F4uSz/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.R6dF8F4uSz/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/clngnx0igvhmp7l1w6ng4adv8hg882pw-hasktorch-CudaHashMap-0.1.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/zzcqph4jn5jhx97npvnqcc90qqr2kzq9-hasktorch-CudaHashMap-0.1.1.0-doc/share/doc/hasktorch-CudaHashMap-0.1.1.0 --with-gcc=gcc --package-db=/build/tmp.R6dF8F4uSz/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/2dad25dvgk3sj1qpqrxnpl5nl46vdyi2-ghc-9.12.4.20261118/lib
Using Parsec parser
cmake: callProcess: posix_spawnp: does not exist (No such file or directory)</pre>

haskellPackages.heph-aligned-storable
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: heph-aligned-storable.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.IyVMgOr5fv/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.IyVMgOr5fv/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/yqy37ib32dr3ix4zisxz3g7hn7ldmy90-heph-aligned-storable-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/ccxr9ciixcjpqbz8iba7nr7k1186v5l2-heph-aligned-storable-0.1.0.0-doc/share/doc/heph-aligned-storable-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.IyVMgOr5fv/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/2dad25dvgk3sj1qpqrxnpl5nl46vdyi2-ghc-9.12.4.20261118/lib
Using Parsec parser
Configuring heph-aligned-storable-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hedgehog &gt;=1.0.4 &amp;&amp; &lt;1.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8487:Distribution.Simple.Configure
</pre>

haskellPackages.ihaskell-dataframe
<pre>Using tar found on system at:
/nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35/bin/tar
No uhc found
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Preprocessing executable &#x27;ihaskell-dataframe-exe&#x27; for ihaskell-dataframe-0.1.0.0...
Building executable &#x27;ihaskell-dataframe-exe&#x27; for ihaskell-dataframe-0.1.0.0...
[1 of 2] Compiling Main             ( app/Main.hs, dist/build/ihaskell-dataframe-exe/ihaskell-dataframe-exe-tmp/Main.o )
[2 of 2] Compiling Paths_ihaskell_dataframe ( dist/build/ihaskell-dataframe-exe/autogen/Paths_ihaskell_dataframe.hs, dist/build/ihaskell-dataframe-exe/ihaskell-dataframe-exe-tmp/Paths_ihaskell_dataframe.o )
[3 of 3] Linking dist/build/ihaskell-dataframe-exe/ihaskell-dataframe-exe
Preprocessing library for ihaskell-dataframe-0.1.0.0...
Building library for ihaskell-dataframe-0.1.0.0...
[1 of 2] Compiling IHaskell.Display.Dataframe ( src/IHaskell/Display/Dataframe.hs, dist/build/IHaskell/Display/Dataframe.o, dist/build/IHaskell/Display/Dataframe.dyn_o )
src/IHaskell/Display/Dataframe.hs:7:36: error: [8;;https://errors.haskell.org/messages/GHC-61689GHC-616898;;]
    Module ‘DataFrame.Display.Web.Plot’ does not export ‘HtmlPlot(..)’.
  |
7 | import DataFrame.Display.Web.Plot (HtmlPlot(..))
  |                                    ^^^^^^^^^^^^

[2 of 2] Compiling Paths_ihaskell_dataframe ( dist/build/autogen/Paths_ihaskell_dataframe.hs, dist/build/Paths_ihaskell_dataframe.o, dist/build/Paths_ihaskell_dataframe.dyn_o )</pre>

haskellPackages.symplectic-chp
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.jNZSf0Ew2x/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.jNZSf0Ew2x/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/wrj8lgf5b48xms652asifvjl4c85babd-symplectic-chp-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/7mcckn2m5v4dap65yiz2fpdf9i061n6g-symplectic-chp-0.2.0.0-doc/share/doc/symplectic-chp-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.jNZSf0Ew2x/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib
Using Parsec parser
Configuring symplectic-chp-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14 &amp;&amp; &lt;2.16,
    random &gt;=1.2 &amp;&amp; &lt;1.3,
    time &gt;=1.11 &amp;&amp; &lt;1.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8487:Distribution.Simple.Configure
</pre>

haskellPackages.roc-id
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: roc-id.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.OC3bvi6pgq/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.OC3bvi6pgq/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/wsqr28vdmk1whli3gk429vfdf5i9n8iv-roc-id-0.4.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/x7jll4gi1h7kknvvc18ydfi74m3m1rh2-roc-id-0.4.0.0-doc/share/doc/roc-id-0.4.0.0 --with-gcc=gcc --package-db=/build/tmp.OC3bvi6pgq/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/2dad25dvgk3sj1qpqrxnpl5nl46vdyi2-ghc-9.12.4.20261118/lib
Using Parsec parser
Configuring roc-id-0.4.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    doctest &gt;=0.24.2 &amp;&amp; &lt;0.25, microlens &gt;=0.5.0.0 &amp;&amp; &lt;0.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8487:Distribution.Simple.Configure
</pre>
