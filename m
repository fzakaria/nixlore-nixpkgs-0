From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-typelits-natnormalise: jailbreak and patch tests
Date: Mon, 18 Aug 2025 14:35:02 +0000
Message-ID: <432513.c3197197791@nixpkgs.nixlore.dev>
In-Reply-To: <432513@nixpkgs.nixlore.dev>
References: <432513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432513#issuecomment-3197197791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432513`
Commit: `2bfc888eaaeec18e87c0093bba968a628bac2720`

---
### `x86_64-linux`

  :x: 31 packages failed to build:

- haskellPackages.calamity
- haskellPackages.calamity.doc
- haskellPackages.circuit-notation
- haskellPackages.circuit-notation.doc
- haskellPackages.clash-ghc
- haskellPackages.clash-ghc.doc
- haskellPackages.clash-lib
- haskellPackages.clash-lib.data
- haskellPackages.clash-lib.doc
- haskellPackages.clash-prelude
- haskellPackages.clash-prelude-hedgehog
- haskellPackages.clash-prelude-hedgehog.doc
- haskellPackages.clash-prelude.doc
- haskellPackages.clash-shake
- haskellPackages.clash-shake.doc
- haskellPackages.dahdit
- haskellPackages.dahdit-network
- haskellPackages.dahdit-network.doc
- haskellPackages.dahdit.doc
- haskellPackages.ghc-typelits-extra
- haskellPackages.ghc-typelits-extra.doc
- haskellPackages.hasktorch
- haskellPackages.hasktorch.doc
- haskellPackages.ice40-prim
- haskellPackages.ice40-prim.doc
- haskellPackages.lion
- haskellPackages.lion.doc
- haskellPackages.sized
- haskellPackages.sized.doc
- haskellPackages.type-natural
- haskellPackages.type-natural.doc

  :white_check_mark: 20 packages built:

- haskellPackages.acts
- haskellPackages.bins
- haskellPackages.bins.doc
- haskellPackages.emd
- haskellPackages.emd.doc
- haskellPackages.finitary
- haskellPackages.finitary.doc
- haskellPackages.ghc-typelits-knownnat
- haskellPackages.ghc-typelits-knownnat.doc
- haskellPackages.ghc-typelits-natnormalise
- haskellPackages.ghc-typelits-natnormalise.doc
- haskellPackages.hmatrix-backprop
- haskellPackages.hmatrix-backprop.doc
- haskellPackages.hmatrix-vector-sized
- haskellPackages.hmatrix-vector-sized.doc
- haskellPackages.matrix-static
- haskellPackages.matrix-static.doc
- haskellPackages.modular
- haskellPackages.modular.doc
- haskellPackages.typerep-map

---

Error logs: `x86_64-linux`

haskellPackages.dahdit
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.kWVKRy5SUg/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.kWVKRy5SUg/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/mrgjjfgwmb27y0bhg5x3dvadc1wb5l8n-dahdit-0.8.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/cvb9kkvkszl4vad2sqxrf415m6qq1ha8-dahdit-0.8.0-doc/share/doc/dahdit-0.8.0 --with-gcc=gcc --package-db=/build/tmp.kWVKRy5SUg/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4kark163478mlnx42k2gakrji1z43z9m-ncurses-6.5/lib --extra-lib-dirs=/nix/store/qfz8slc34jinyfkvmskaplijj8a79w25-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/qg2k9xl5af62zzlynwfim5f3ajwai88v-elfutils-0.193/lib --extra-lib-dirs=/nix/store/f6yc9mbdp17kh3p70lhlix1w21jlj5kp-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/sbhy9snfwl00agyy54jra3k6il6s1rxh-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/a6ch4glhsgzpn9i9cqzpdlmbli5ylff7-ghc-9.10.2/lib
Using Parsec parser
Configuring dahdit-0.8.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    containers >=0.6 && <0.7, data-default >=0.7 && <0.8
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-8080:Distribution.Simple.Configure
</pre>

haskellPackages.ghc-typelits-extra
<pre>                                   (CmpNat (x + 1) (Max x y)) True True False’
                           with ‘True’
            Expected: Proxy ((x + 1) <=? Max x y) -> Proxy True
              Actual: Proxy True -> Proxy True
          • In the expression: id
            In an equation for ‘testFail25’: testFail25 _ _ = id
          • Relevant bindings include
              testFail25 :: Proxy x
                            -> Proxy y -> Proxy ((x + 1) <=? Max x y) -> Proxy True
                (bound at tests-ghc-9.4/ErrorTests.hs:92:1)
      (deferred type error)
      Use -p '/(x+1 <=? Max x y) \/~ True/' to rerun this test only.
    (x <= n) /=> (Max x y) ~ n:                                           OK
    n + 2 <=? Max (n + 1) 1 /~ True:                                      OK

2 out of 84 tests failed (0.00s)
Test suite test-ghc-typelits-extra: FAIL
Test suite logged to:
dist/test/ghc-typelits-extra-0.4.8-test-ghc-typelits-extra.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>
