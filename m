From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.finite-typelits: patch for QuickCheck 2.17
Date: Mon, 07 Dec 2026 15:20:07 +0000
Message-ID: <598796.c7486666943@nixpkgs.nixlore.dev>
In-Reply-To: <598796@nixpkgs.nixlore.dev>
References: <598796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598796#issuecomment-7486666943
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598796`
Commit: `08ba946655eb7cdf5922743a42b6fa1765bb1b43`

---
### `aarch64-darwin`

  ⏩ 58 packages marked as broken and skipped:

- haskellPackages.Frames-beam
- haskellPackages.beam-newtype-field
- haskellPackages.beam-automigrate
- haskellPackages.beam-mysql
- haskellPackages.NTRU
- haskellPackages.bludigon
- haskellPackages.brush-strokes
- haskellPackages.brush-stroking
- haskellPackages.eigen-hhlo
- haskellPackages.elliptic-curve
- haskellPackages.essence-of-live-coding-gloss-example
- haskellPackages.essence-of-live-coding-pulse-example
- haskellPackages.cleveland
- haskellPackages.finitary-optics
- haskellPackages.finitary-derive
- haskellPackages.galois-fft
- haskellPackages.galois-field
- haskellPackages.gargamelle-effect
- haskellPackages.bulletproofs
- haskellPackages.arithmetic-circuits
- haskellPackages.goal-core
- haskellPackages.goal-graphical
- haskellPackages.goal-probability
- haskellPackages.gtvm-hs
- haskellPackages.hamilton
- haskellPackages.goal-geometry
- haskellPackages.hasktorch-zoo
- haskellPackages.hbayesian
- haskellPackages.hhlo
- haskellPackages.igrf
- haskellPackages.imm
- haskellPackages.indigo
- haskellPackages.keelung
- haskellPackages.gargamelle-workflow
- haskellPackages.morley
- haskellPackages.gargamelle-persistence
- haskellPackages.neural
- haskellPackages.morley-upgradeable
- haskellPackages.pairing
- haskellPackages.poly
- haskellPackages.posable
- haskellPackages.preql
- haskellPackages.lorentz
- haskellPackages.nom
- haskellPackages.servant-util-beam-pg
- haskellPackages.taiwan-id
- haskellPackages.talash
- haskellPackages.tensor-safe
- haskellPackages.tesla
- haskellPackages.typson-beam
- haskellPackages.wireguard-hs
- haskellPackages.z85
- haskellPackages.Shpadoinkle-examples
- haskellPackages.morley-client
- haskellPackages.gachi-retrofit
- haskellPackages.gachi-cli
- haskellPackages.tsweb
- haskellPackages.wikimusic-api

  ❌ 20 packages failed to build:

- haskellPackages.arrow-utils
- haskellPackages.cube-hs
- haskellPackages.dataframe-hasktorch
- haskellPackages.dtmc
- haskellPackages.advent-of-code-api
- haskellPackages.fir
- haskellPackages.hasktorch
- haskellPackages.hasktorch-CudaHashMap
- haskellPackages.beam-duckdb
- haskellPackages.heph-aligned-storable
- haskellPackages.polytropos-beam
- haskellPackages.ihaskell-dataframe
- haskellPackages.symplectic-chp
- haskellPackages.roc-id
- haskellPackages.rhine
- haskellPackages.rhine-gloss
- haskellPackages.rhine-terminal
- haskellPackages.wled-json
- haskellPackages.rhine-bayes
- haskellPackages.rhine-bayes_1_8

  ✅ 26 packages built:

- haskellPackages.acts
- haskellPackages.bins
- haskellPackages.blucontrol
- blucontrol
- haskellPackages.beam-core
- haskellPackages.beam-migrate
- haskellPackages.beam-postgres
- haskellPackages.emd
- haskellPackages.finitary
- haskellPackages.finite-typelits
- haskellPackages.essence-of-live-coding
- haskellPackages.essence-of-live-coding-quickcheck
- haskellPackages.essence-of-live-coding-vivid
- haskellPackages.essence-of-live-coding-warp
- haskellPackages.essence-of-live-coding-gloss
- haskellPackages.hasmtlib
- haskellPackages.beam-sqlite
- haskellPackages.beam-large-records
- haskellPackages.binrep-instances
- haskellPackages.hmatrix-vector-sized
- haskellPackages.hmatrix-backprop
- haskellPackages.strongweak
- haskellPackages.vector-sized
- haskellPackages.essence-of-live-coding-pulse
- haskellPackages.simple-expr
- haskellPackages.inf-backprop

---

Error logs: `aarch64-darwin`

haskellPackages.arrow-utils
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: arrow-utils.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-94461-2348202814/tmp.ARb80BBY0e/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-94461-2348202814/tmp.ARb80BBY0e/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/c9han7nwck5x9sw5pzzjiy6jbjv3b29i-arrow-utils-0.1.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/1vk2bb2qm8mh903fsz2rnrh8dg5xb45w-arrow-utils-0.1.2-doc/share/doc/arrow-utils-0.1.2 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-94461-2348202814/tmp.ARb80BBY0e/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
Configuring arrow-utils-0.1.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.0 &amp;&amp; &lt;2.16
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6bf2:Distribution.Simple.Configure
</pre>

haskellPackages.cube-hs
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: cube-hs.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-94461-2348202817/tmp.DTJ2fmJ8g6/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-94461-2348202817/tmp.DTJ2fmJ8g6/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/iyz3dqm2xy37352dzkysxg581d4yc7dr-cube-hs-0.5.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/3i40d7rf45n2z1cgyf22wrgrcqmrjw48-cube-hs-0.5.1.0-doc/share/doc/cube-hs-0.5.1.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-94461-2348202817/tmp.DTJ2fmJ8g6/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
Configuring cube-hs-0.5.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base &gt;=4.18.3.0 &amp;&amp; &lt;4.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6bf2:Distribution.Simple.Configure
</pre>

haskellPackages.dtmc
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: dtmc.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-94461-2348202648/tmp.BrU5xpFE1h/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-94461-2348202648/tmp.BrU5xpFE1h/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/lflvgrkda0a6csx1n4ahd1pyf5yfwlwa-dtmc-0.3.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/18crdp1fw4blsbvdrsg83wyj2q4g8awh-dtmc-0.3.0.0-doc/share/doc/dtmc-0.3.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-94461-2348202648/tmp.BrU5xpFE1h/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
Configuring dtmc-0.3.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.18 &amp;&amp; &lt;2.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6bf2:Distribution.Simple.Configure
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
buildPhase completed in 2 minutes 14 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
Running 1 test suites...
Test suite fir-tests: RUNNING...

Test suite fir-tests: ERROR
Test suite logged to: dist/test/fir-0.1.0.0-fir-tests.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.heph-aligned-storable
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: heph-aligned-storable.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-94461-2348202823/tmp.JYL6q6DVf2/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-94461-2348202823/tmp.JYL6q6DVf2/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/dh1906sb0p0y7wih8dadp3ci4na6vrzk-heph-aligned-storable-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/lb8zndal1jl6bx5srkkk9yiqhn016n2f-heph-aligned-storable-0.1.0.0-doc/share/doc/heph-aligned-storable-0.1.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-94461-2348202823/tmp.JYL6q6DVf2/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-lib-dirs=/nix/store/8g7cc10ynawgccry989swaiidxcqqksj-ghc-9.12.4.20261118/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
Configuring heph-aligned-storable-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hedgehog &gt;=1.0.4 &amp;&amp; &lt;1.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6bf2:Distribution.Simple.Configure
</pre>

haskellPackages.symplectic-chp
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-94461-2348202868/tmp.B9KSkFFHQ2/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-94461-2348202868/tmp.B9KSkFFHQ2/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/jnighwq7zjg1s61xm2597i8yz4hq236d-symplectic-chp-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/l11ng0nqmr2psl524j6w99wf8f4jlarl-symplectic-chp-0.2.0.0-doc/share/doc/symplectic-chp-0.2.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-94461-2348202868/tmp.B9KSkFFHQ2/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
Configuring symplectic-chp-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14 &amp;&amp; &lt;2.16,
    random &gt;=1.2 &amp;&amp; &lt;1.3,
    time &gt;=1.11 &amp;&amp; &lt;1.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6bf2:Distribution.Simple.Configure
</pre>

haskellPackages.roc-id
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Converting the following .cabal files to UNIX line endings: roc-id.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-94461-2348202846/tmp.rz6nPjb3rs/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-94461-2348202846/tmp.rz6nPjb3rs/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/xrvzpkh60ij4jx138rxq7ij7i1bsrqhx-roc-id-0.4.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/r5i2k006dpaq40p02jnbjx7fv8xvwbvn-roc-id-0.4.0.0-doc/share/doc/roc-id-0.4.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-94461-2348202846/tmp.rz6nPjb3rs/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/4s58f4jqkdf8c5s6vakk1lnxg1492i0b-ncurses-6.6/lib --extra-lib-dirs=/nix/store/iph502k79qc8hq899jvrh22wprkg0f5l-libffi-40/lib --extra-lib-dirs=/nix/store/lqvnlskh76m97xz81fz4mxh0ajcbhiqv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/include --extra-lib-dirs=/nix/store/j5c32dqm3lbgm2kdid9ppsansk6gpcmm-libcxx-22.1.6+apple-sdk-27.0/lib --extra-include-dirs=/nix/store/9qgm2xyfnnmkp1a67lm9dkzvsbwa7d6k-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/v0jpq6l4fapiy0nf8lx4zhnn6lafkxfr-compiler-rt-libc-21.1.8/lib --extra-lib-dirs=/nix/store/8g7cc10ynawgccry989swaiidxcqqksj-ghc-9.12.4.20261118/lib --extra-include-dirs=/nix/store/z0rf8pclb4ia2rc1q85v04ibj65gd5mf-libiconv-115.100.1-dev/include --extra-lib-dirs=/nix/store/j79ib8jw7p73431fxkx7n9590h4kb0gx-libiconv-115.100.1/lib --extra-include-dirs=/nix/store/2niw8x9qx8nd5r38pf7v4hzwqhbdv3wp-libresolv-96-dev/include --extra-lib-dirs=/nix/store/lqnh1sfjyf73yqkvjyy9r2d90czh9lz0-libresolv-96/lib --extra-include-dirs=/nix/store/ak84vsy66ylzhsadakrl7vb8iabf811x-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/qqpxfpxbv1z6jriv32n94ran53yna37m-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/40sxri8zq0md9s6sgkjagfv0cb7zk901-libutil-73/lib
Using Parsec parser
Configuring roc-id-0.4.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    doctest &gt;=0.24.2 &amp;&amp; &lt;0.25, microlens &gt;=0.5.0.0 &amp;&amp; &lt;0.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6bf2:Distribution.Simple.Configure
</pre>
