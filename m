From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgmq: 1.6.1 -> 1.7.0
Date: Sat, 13 Sep 2025 12:32:32 +0000
Message-ID: <442122.c3288289543@nixpkgs.nixlore.dev>
In-Reply-To: <442122@nixpkgs.nixlore.dev>
References: <442122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442122#issuecomment-3288289543
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442122`
Commit: `3995c1531f69e7a327810472b28c57c4180dec82`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.haskell-bee-pgmq
- haskellPackages.haskell-bee-pgmq.doc

  :white_check_mark: 9 packages built:

- haskellPackages.haskell-pgmq
- haskellPackages.haskell-pgmq.data
- haskellPackages.haskell-pgmq.doc
- postgresql13Packages.pgmq
- postgresql14Packages.pgmq
- postgresql15Packages.pgmq
- postgresql16Packages.pgmq
- postgresqlPackages.pgmq (postgresql17Packages.pgmq)
- postgresql18Packages.pgmq

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- haskellPackages.haskell-bee-pgmq
- haskellPackages.haskell-bee-pgmq.doc

  :white_check_mark: 9 packages built:

- haskellPackages.haskell-pgmq
- haskellPackages.haskell-pgmq.data
- haskellPackages.haskell-pgmq.doc
- postgresql13Packages.pgmq
- postgresql14Packages.pgmq
- postgresql15Packages.pgmq
- postgresql16Packages.pgmq
- postgresqlPackages.pgmq (postgresql17Packages.pgmq)
- postgresql18Packages.pgmq

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- postgresql13Packages.pgmq
- postgresql14Packages.pgmq
- postgresql15Packages.pgmq
- postgresql16Packages.pgmq
- postgresqlPackages.pgmq (postgresql17Packages.pgmq)
- postgresql18Packages.pgmq

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- postgresql13Packages.pgmq
- postgresql14Packages.pgmq
- postgresql15Packages.pgmq
- postgresql16Packages.pgmq
- postgresqlPackages.pgmq (postgresql17Packages.pgmq)
- postgresql18Packages.pgmq

---

Error logs: `x86_64-linux`

haskellPackages.haskell-bee-pgmq
<pre>setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "haskell-bee-pgmq-0.1.0.0/tests/Test/Integration/PGMQ.hs"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.8Y9cF9w7OZ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.8Y9cF9w7OZ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/r2jx4mfakws7rk3kn79vrix5llmxwmv3-haskell-bee-pgmq-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/y6vdxvz6l3q2412hsiiyyqq2kkar93g2-haskell-bee-pgmq-0.1.0.0-doc/share/doc/haskell-bee-pgmq-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.8Y9cF9w7OZ/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/6zdgga8jx741p46wmx8xyibwz3x3fps6-ncurses-6.5/lib --extra-lib-dirs=/nix/store/i6a553gjc2i4r4p54qk5mdy3ybsiydwk-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/hnzqas16kwcvaj2j5wb4izxdh692f9vn-elfutils-0.193/lib --extra-lib-dirs=/nix/store/12m0v9p2c5pshd8m201z8la0ijd95ri9-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/z6bn6ri10cax3lnyc4hx628hgdvaxgf1-numactl-2.0.18/lib
Using Parsec parser
Configuring haskell-bee-pgmq-0.1.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-132a:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
postgresql-libpq >=0.10 && <=0.11
</pre>

---

Error logs: `aarch64-linux`

haskellPackages.haskell-bee-pgmq
<pre>setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "haskell-bee-pgmq-0.1.0.0/tests/Test/Integration/PGMQ.hs"
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: compileBuildDriverPhase
@nix {"action":"setPhase","phase":"compileBuildDriverPhase"}
setupCompileFlags: -package-db=/build/tmp.zZH7KGW5ZR/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.zZH7KGW5ZR/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
configureFlags: --verbose --prefix=/nix/store/gjrg32bycyk8gsfa8qc1g1077x0ks5g8-haskell-bee-pgmq-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/iwhcyh93c0nxixscbnlykvv4w8fcbwqx-haskell-bee-pgmq-0.1.0.0-doc/share/doc/haskell-bee-pgmq-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.zZH7KGW5ZR/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/6kf7bh8xv5hd7lpg8g68nxywff5ndyps-ncurses-6.5/lib --extra-lib-dirs=/nix/store/a25czk460v7wh2ag6rq5m3yalj14a79a-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/cxakxd4fshqy24fpz1vy0vwbs9mw579k-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/gjiap6ba1hi577b2wpb3s4dcp06y8vvl-numactl-2.0.18/lib
Using Parsec parser
Configuring haskell-bee-pgmq-0.1.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-c884:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
postgresql-libpq >=0.10 && <=0.11
</pre>
