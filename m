From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.finite-typelits: patch for QuickCheck 2.17
Date: Mon, 07 Dec 2026 15:43:30 +0000
Message-ID: <598796.c7487404243@nixpkgs.nixlore.dev>
In-Reply-To: <598796@nixpkgs.nixlore.dev>
References: <598796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598796#issuecomment-7487404243
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598796`
Commit: `08ba946655eb7cdf5922743a42b6fa1765bb1b43`

---
### `aarch64-linux`

  ⏩ 57 packages marked as broken and skipped:

- haskellPackages.Frames-beam
- haskellPackages.beam-mysql
- haskellPackages.beam-automigrate
- haskellPackages.beam-newtype-field
- haskellPackages.NTRU
- haskellPackages.bludigon
- haskellPackages.brush-strokes
- haskellPackages.brush-stroking
- haskellPackages.eigen-hhlo
- haskellPackages.cleveland
- haskellPackages.essence-of-live-coding-gloss-example
- haskellPackages.elliptic-curve
- haskellPackages.essence-of-live-coding-pulse-example
- haskellPackages.bulletproofs
- haskellPackages.arithmetic-circuits
- haskellPackages.finitary-optics
- haskellPackages.finitary-derive
- haskellPackages.galois-fft
- haskellPackages.galois-field
- haskellPackages.gargamelle-effect
- haskellPackages.goal-core
- haskellPackages.goal-geometry
- haskellPackages.goal-graphical
- haskellPackages.goal-probability
- haskellPackages.gtvm-hs
- haskellPackages.hamilton
- haskellPackages.hbayesian
- haskellPackages.hhlo
- haskellPackages.igrf
- haskellPackages.imm
- haskellPackages.indigo
- haskellPackages.keelung
- haskellPackages.lorentz
- haskellPackages.morley
- haskellPackages.neural
- haskellPackages.morley-upgradeable
- haskellPackages.pairing
- haskellPackages.poly
- haskellPackages.posable
- haskellPackages.preql
- haskellPackages.nom
- haskellPackages.morley-client
- haskellPackages.gargamelle-persistence
- haskellPackages.gargamelle-workflow
- haskellPackages.servant-util-beam-pg
- haskellPackages.Shpadoinkle-examples
- haskellPackages.taiwan-id
- haskellPackages.talash
- haskellPackages.tensor-safe
- haskellPackages.tesla
- haskellPackages.typson-beam
- haskellPackages.wireguard-hs
- haskellPackages.z85
- haskellPackages.tsweb
- haskellPackages.gachi-cli
- haskellPackages.gachi-retrofit
- haskellPackages.wikimusic-api

  ❌ 16 packages failed to build:

- haskellPackages.arrow-utils
- haskellPackages.dtmc
- haskellPackages.cube-hs
- haskellPackages.fir
- haskellPackages.advent-of-code-api
- haskellPackages.heph-aligned-storable
- haskellPackages.polytropos-beam
- haskellPackages.beam-duckdb
- haskellPackages.roc-id
- haskellPackages.symplectic-chp
- haskellPackages.rhine
- haskellPackages.wled-json
- haskellPackages.rhine-terminal
- haskellPackages.rhine-gloss
- haskellPackages.rhine-bayes
- haskellPackages.rhine-bayes_1_8

  ✅ 27 packages built:

- haskellPackages.bins
- haskellPackages.beam-core
- haskellPackages.acts
- haskellPackages.blucontrol
- blucontrol
- haskellPackages.emd
- haskellPackages.essence-of-live-coding
- haskellPackages.essence-of-live-coding-PortMidi
- haskellPackages.finitary
- haskellPackages.finite-typelits
- haskellPackages.essence-of-live-coding-warp
- haskellPackages.essence-of-live-coding-quickcheck
- haskellPackages.essence-of-live-coding-pulse
- haskellPackages.binrep-instances
- haskellPackages.beam-migrate
- haskellPackages.hasmtlib
- haskellPackages.hmatrix-vector-sized
- haskellPackages.hmatrix-backprop
- haskellPackages.beam-postgres
- haskellPackages.essence-of-live-coding-vivid
- haskellPackages.beam-sqlite
- haskellPackages.strongweak
- haskellPackages.essence-of-live-coding-gloss
- haskellPackages.vector-sized
- haskellPackages.beam-large-records
- haskellPackages.simple-expr
- haskellPackages.inf-backprop

---

Error logs: `aarch64-linux`

haskellPackages.arrow-utils
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Converting the following .cabal files to UNIX line endings: arrow-utils.cabal
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.zcirxOLVBi/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.zcirxOLVBi/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/in86fanx3rgqgc1x9h0203gy0jml0m4p-arrow-utils-0.1.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/n1zrs84hxy1n9zgnz4l135mklz94ky58-arrow-utils-0.1.2-doc/share/doc/arrow-utils-0.1.2 --with-gcc=gcc --package-db=/build/tmp.zcirxOLVBi/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib
Using Parsec parser
Configuring arrow-utils-0.1.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.13.0 &amp;&amp; &lt;2.16
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5c62:Distribution.Simple.Configure
</pre>

haskellPackages.dtmc
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Converting the following .cabal files to UNIX line endings: dtmc.cabal
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.W1dHUhaDqJ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.W1dHUhaDqJ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/16grcikr4i2qidkbhdzbg37h1sm0s5fj-dtmc-0.3.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/4z03fzsc2zsj2fwxhsvz45inn5h20c4n-dtmc-0.3.0.0-doc/share/doc/dtmc-0.3.0.0 --with-gcc=gcc --package-db=/build/tmp.W1dHUhaDqJ/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib
Using Parsec parser
Configuring dtmc-0.3.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.18 &amp;&amp; &lt;2.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5c62:Distribution.Simple.Configure
</pre>

haskellPackages.cube-hs
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Converting the following .cabal files to UNIX line endings: cube-hs.cabal
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.YWH9G1DjRW/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.YWH9G1DjRW/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/ihqs2ipbvmlw9g3sb1fc7h65gx7r36zb-cube-hs-0.5.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/jv0fcjd46db31mhhsj1hhhsxpbcpbmzg-cube-hs-0.5.1.0-doc/share/doc/cube-hs-0.5.1.0 --with-gcc=gcc --package-db=/build/tmp.YWH9G1DjRW/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib
Using Parsec parser
Configuring cube-hs-0.5.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base &gt;=4.18.3.0 &amp;&amp; &lt;4.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5c62:Distribution.Simple.Configure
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
buildPhase completed in 1 minutes 3 seconds
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
Running 1 test suites...
Test suite fir-tests: RUNNING...

Test suite fir-tests: ERROR
Test suite logged to: dist/test/fir-0.1.0.0-fir-tests.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.heph-aligned-storable
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Converting the following .cabal files to UNIX line endings: heph-aligned-storable.cabal
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.m37V56TiPR/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.m37V56TiPR/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/f962m5jakg27dph1flml4dmaq90vvfy6-heph-aligned-storable-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/rz7x2zq9z9b5wcm9hlw14rqqyd6j753y-heph-aligned-storable-0.1.0.0-doc/share/doc/heph-aligned-storable-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.m37V56TiPR/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b4dshfjr45pa6sifmljc9701n8fgv6qx-ghc-9.12.4.20261118/lib
Using Parsec parser
Configuring heph-aligned-storable-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hedgehog &gt;=1.0.4 &amp;&amp; &lt;1.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5c62:Distribution.Simple.Configure
</pre>

haskellPackages.roc-id
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Converting the following .cabal files to UNIX line endings: roc-id.cabal
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.erXRAwoKSb/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.erXRAwoKSb/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/qkcanaiy1ilmbmw1s5i05s379k36cmsc-roc-id-0.4.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/v344lys6fzlb5gzhbxj3x3fgm9qk87bd-roc-id-0.4.0.0-doc/share/doc/roc-id-0.4.0.0 --with-gcc=gcc --package-db=/build/tmp.erXRAwoKSb/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b4dshfjr45pa6sifmljc9701n8fgv6qx-ghc-9.12.4.20261118/lib
Using Parsec parser
Configuring roc-id-0.4.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    doctest &gt;=0.24.2 &amp;&amp; &lt;0.25, microlens &gt;=0.5.0.0 &amp;&amp; &lt;0.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5c62:Distribution.Simple.Configure
</pre>

haskellPackages.symplectic-chp
<pre>Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.OjytyygLNa/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.OjytyygLNa/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/0mdfdrks6jvrj01jg2bi36j8pgyzhclm-symplectic-chp-0.2.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/j2sm727pg7db35rzd1399ad2zv1zw8kr-symplectic-chp-0.2.0.0-doc/share/doc/symplectic-chp-0.2.0.0 --with-gcc=gcc --package-db=/build/tmp.OjytyygLNa/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/75wcbpqsd6rz5gpb3ckkiqr1zdjg2ql7-ncurses-6.6/lib --extra-lib-dirs=/nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/hc242dyfqbp4m466jrjqqs1mkyklf01p-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/4a7bqzcajgkpfmnav2bzwcfa55x0s0dj-numactl-2.0.18/lib
Using Parsec parser
Configuring symplectic-chp-0.2.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14 &amp;&amp; &lt;2.16,
    random &gt;=1.2 &amp;&amp; &lt;1.3,
    time &gt;=1.11 &amp;&amp; &lt;1.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5c62:Distribution.Simple.Configure
</pre>
