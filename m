From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Mon, 08 Sep 2025 13:15:46 +0000
Message-ID: <441171.c3266262548@nixpkgs.nixlore.dev>
In-Reply-To: <441171@nixpkgs.nixlore.dev>
References: <441171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441171#issuecomment-3266262548
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441171`
Commit: `cfacbbe450bcff3eeb91a22c6ca6935088cfe552`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- haskell-language-server
- haskellPackages.haskell-language-server (haskell.packages.ghc910.haskell-language-server)
- haskell.packages.ghc912.haskell-language-server
- haskell.packages.ghc94.haskell-language-server
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server

  :white_check_mark: 17 packages built:

- fourmolu
- haskell.package-list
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

haskellPackages.haskell-language-server
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
Replace Cabal file with edited version from mirror://hackage/haskell-language-server-2.11.0.0/revision/1.cabal.
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.sp2Fh9d2WD/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.sp2Fh9d2WD/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/3dzc3qg5ry0wck77ql26nmas42hvv89y-haskell-language-server-2.11.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.sp2Fh9d2WD/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/3dzc3qg5ry0wck77ql26nmas42hvv89y-haskell-language-server-2.11.0.0/lib/ghc-9.10.2/lib/haskell-language-server-2.11.0.0 --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/dkq38vygkwn487qqz06d0nhiyjdp1288-ncurses-6.5/lib --extra-lib-dirs=/nix/store/4dx3d18k6xhzbckajqj8l0yi63kchn1g-libffi-3.5.1/lib --extra-lib-dirs=/nix/store/wcz76jsgp7yyj1fadkns88l97izy68g9-elfutils-0.193/lib --extra-lib-dirs=/nix/store/9zhmhc4d3fw7xppmy0bj3n91xqr6lzdq-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/i852vgi8w1rwmx405jhldwakyc1pfxh7-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/b30r2r29j1x5y8m7wzqmzrvsw84sfk3d-ghc-9.10.2/lib
Using Parsec parser
Configuring haskell-language-server-2.11.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    Diff >=0.5 && <0.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-70fd:Distribution.Simple.Configure
</pre>
