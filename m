From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Tue, 09 Sep 2025 10:37:17 +0000
Message-ID: <441171.r3200802141@nixpkgs.nixlore.dev>
In-Reply-To: <441171@nixpkgs.nixlore.dev>
References: <441171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441171#pullrequestreview-3200802141
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441171`
Commit: `f1a43b4541de1ad2527041aac2337622428a3fad`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- haskell.packages.ghc912.haskell-language-server
- haskell.packages.ghc94.haskell-language-server
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server
- haskellPackages.Clash-Royale-Hack-Cheats
- haskellPackages.Clash-Royale-Hack-Cheats.doc
- haskellPackages.Eight-Ball-Pool-Hack-Cheats
- haskellPackages.Eight-Ball-Pool-Hack-Cheats.doc
- haskellPackages.Facebook-Password-Hacker-Online-Latest-Version
- haskellPackages.Facebook-Password-Hacker-Online-Latest-Version.doc
- haskellPackages.Fortnite-Hack-Cheats-Free-V-Bucks-Generator
- haskellPackages.Fortnite-Hack-Cheats-Free-V-Bucks-Generator.doc
- haskellPackages.Mobile-Legends-Hack-Cheats
- haskellPackages.Mobile-Legends-Hack-Cheats.doc
- haskellPackages.free-v-bucks-generator-no-survey
- haskellPackages.free-v-bucks-generator-no-survey.doc
- haskellPackages.my-test-docs
- haskellPackages.my-test-docs.doc
- haskellPackages.tslib
- haskellPackages.tslib.doc

  :white_check_mark: 19 packages built:

- fourmolu
- haskell-language-server
- haskell.package-list
- haskellPackages.haskell-language-server (haskell.packages.ghc910.haskell-language-server)
- haskellPackages.fourmolu
- haskellPackages.fourmolu.doc
- haskellPackages.ghcide
- haskellPackages.ghcide.doc
- haskellPackages.hls-plugin-api
- haskellPackages.hls-plugin-api.doc
- haskellPackages.hls-test-utils
- haskellPackages.hls-test-utils.doc
- haskellPackages.ormolu
- haskellPackages.ormolu.bin
- haskellPackages.ormolu.doc
- haskellPackages.stylish-haskell
- haskellPackages.stylish-haskell.doc
- ormolu (ormolu.bin)
- stylish-haskell

---

Error logs: `x86_64-linux`

haskellPackages.Clash-Royale-Hack-Cheats
<pre>Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.z7RYq0H7q5/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.z7RYq0H7q5/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/rz0hip7w1yl3pk3168kgd6s6ciqv990w-Clash-Royale-Hack-Cheats-1.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/zxbz0ca53jbgj4yrakmp655wlyk46kvs-Clash-Royale-Hack-Cheats-1.0.1-doc/share/doc/Clash-Royale-Hack-Cheats-1.0.1 --with-gcc=gcc --package-db=/build/tmp.z7RYq0H7q5/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring Clash-Royale-Hack-Cheats-1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck >=2.8 && <2.12,
    base >=4.8 && <4.11,
    doctest >=0.11.3 && <0.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.Eight-Ball-Pool-Hack-Cheats
<pre>Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.NAIYI7Z9MS/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.NAIYI7Z9MS/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/59n6acf45krxjaga91nzvakf3hngylg0-Eight-Ball-Pool-Hack-Cheats-1.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/cadfz1qihwmd0c7m5sv82j5a7y6ads0r-Eight-Ball-Pool-Hack-Cheats-1.0.1-doc/share/doc/Eight-Ball-Pool-Hack-Cheats-1.0.1 --with-gcc=gcc --package-db=/build/tmp.NAIYI7Z9MS/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring Eight-Ball-Pool-Hack-Cheats-1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck >=2.8 && <2.12,
    base >=4.8 && <4.11,
    doctest >=0.11.3 && <0.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.Facebook-Password-Hacker-Online-Latest-Version
<pre>@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.8UyaILY1au/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.8UyaILY1au/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/d7qihs0dwdlqx3krxn8xdyjsc34v0bqi-Facebook-Password-Hacker-Online-Latest-Version-1.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/j8mdl3g6jb67prxzgj4zmfx0gyladphf-Facebook-Password-Hacker-Online-Latest-Version-1.0.1-doc/share/doc/Facebook-Password-Hacker-Online-Latest-Version-1.0.1 --with-gcc=gcc --package-db=/build/tmp.8UyaILY1au/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring Facebook-Password-Hacker-Online-Latest-Version-1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck >=2.8 && <2.12,
    base >=4.8 && <4.11,
    doctest >=0.11.3 && <0.14,
    servant-auth >=0.3 && <0.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.Fortnite-Hack-Cheats-Free-V-Bucks-Generator
<pre>Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.OnE6udNr6E/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.OnE6udNr6E/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/gbyrzsry71w8rxjhy9ibdpprkdskp6p5-Fortnite-Hack-Cheats-Free-V-Bucks-Generator-1.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/q151qxgs0i07mvkhm40hcfv54mf5vm12-Fortnite-Hack-Cheats-Free-V-Bucks-Generator-1.0.1-doc/share/doc/Fortnite-Hack-Cheats-Free-V-Bucks-Generator-1.0.1 --with-gcc=gcc --package-db=/build/tmp.OnE6udNr6E/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring Fortnite-Hack-Cheats-Free-V-Bucks-Generator-1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck >=2.8 && <2.12,
    base (>=4.8 && <4.0) && >=0 && >=0,
    doctest >=0.11.3 && <0.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.Mobile-Legends-Hack-Cheats
<pre>Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.12BA8CejaZ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.12BA8CejaZ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/2bhpx6mb6790mxj4x2fg96g2l0jr6fvm-Mobile-Legends-Hack-Cheats-1.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/p8vpf9fcn7pwg7788bskcxjsb58cm79n-Mobile-Legends-Hack-Cheats-1.0.1-doc/share/doc/Mobile-Legends-Hack-Cheats-1.0.1 --with-gcc=gcc --package-db=/build/tmp.12BA8CejaZ/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring Mobile-Legends-Hack-Cheats-1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck >=2.8 && <2.12,
    base >=4.8 && <4.11,
    doctest >=0.11.3 && <0.14
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.free-v-bucks-generator-no-survey
<pre>@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.8CJuXRaSTT/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.lhs, /build/tmp.8CJuXRaSTT/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/hj3hpzjmyvbsvary1ynwky132jgvbqcv-free-v-bucks-generator-no-survey-0.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/brlasmim137dq7ps06hr31skr78lw013-free-v-bucks-generator-no-survey-0.3-doc/share/doc/free-v-bucks-generator-no-survey-0.3 --with-gcc=gcc --package-db=/build/tmp.8CJuXRaSTT/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib
Using Parsec parser
Warning: free-v-bucks-generator-no-survey.cabal:16:33: version operators used.
To use version operators the package needs to specify at least 'cabal-version:
>= 1.8'.
Configuring free-v-bucks-generator-no-survey-0.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base >=4.5 && <4.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.my-test-docs
<pre>@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.LUz4ws07bC/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.LUz4ws07bC/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/hig8xq87vp3jxrlbmf1jw555aw0cj8v1-my-test-docs-1.0.12 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/q0gcxj0qhjig51zxniv7sqvx57q02wgy-my-test-docs-1.0.12-doc/share/doc/my-test-docs-1.0.12 --with-gcc=gcc --package-db=/build/tmp.LUz4ws07bC/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring my-test-docs-1.0.12...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck >=2.8 && <2.12,
    base (>=4.8 && <0) && >=0 && >=0,
    doctest >=0.11.3 && <0.14,
    servant-auth >=0.3 && <0.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>

haskellPackages.tslib
<pre>setupCompileFlags: -package-db=/build/tmp.TIEZajD99d/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.TIEZajD99d/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/qmy1rhxw65i8c0irqsxih24h8c5d2vxl-tslib-0.1.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/mlii2sfczm7l8f20hs8gpfd30dqmsn0h-tslib-0.1.4-doc/share/doc/tslib-0.1.4 --with-gcc=gcc --package-db=/build/tmp.TIEZajD99d/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib
Using Parsec parser
Configuring tslib-0.1.4...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    base >=4.8 && <4.9,
    containers >=0.5 && <0.6,
    statistics >=0.11 && <0.14,
    time <1.0,
    vector >=0.10 && <0.11
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>
