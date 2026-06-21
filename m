From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-install: patch for compatibility with semaphore-compat-2.0.0
Date: Sun, 21 Jun 2026 09:09:38 +0000
Message-ID: <531658.c4761482530@nixpkgs.nixlore.dev>
In-Reply-To: <531658@nixpkgs.nixlore.dev>
References: <531658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531658#issuecomment-4761482530
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531658`
Commit: `f394a62a653f4a4c48fb877e651b77b5fab36089`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.lambdabot
- haskellPackages.lambdabot-haskell-plugins
- haskellPackages.mcp-hoogle
- lambdabot

  :white_check_mark: 25 packages built:

- agdaPackages.cubical-mini
- cabal-install
- changedetection-io
- haskellPackages.bhoogle
- haskellPackages.cabal-hoogle
- haskellPackages.cabal-install
- haskellPackages.cabal-install-solver
- haskellPackages.cabal2nix-unstable
- haskellPackages.distribution-nixpkgs-unstable
- haskellPackages.hackage-db-unstable
- haskellPackages.hackage-revdeps
- haskellPackages.hoogle
- jj-pre-push
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- tests.haskell.cabalSdist.helloFromCabalSdist
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.localFromCabalSdist
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.haskell.cabalSdist.localPatchedFromCabalSdist
- tests.haskell.cabalSdist.patchRespected
- tests.haskell.shellFor
- tt-smi
- tt-system-tools

---

haskellPackages.lambdabot-haskell-plugins
<pre>No haskell-suite-pkg found
No hmake found
Using hpc version 0.69 found on system at:
/nix/store/n6gai83i9lbnx10c3a7hwbbc9bfmb8qv-ghc-9.12.4.20260614/bin/hpc-ghc-9.12.4.20260614
Using hsc2hs version 0.68.10 found on system at:
/nix/store/n6gai83i9lbnx10c3a7hwbbc9bfmb8qv-ghc-9.12.4.20260614/bin/hsc2hs-ghc-9.12.4.20260614
Using hscolour version 1.25 found on system at:
/nix/store/xwzaf6jfbpyd4p55wij9zrxs4yfzbnsm-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.12.4.20260614 found on system at:
/nix/store/n6gai83i9lbnx10c3a7hwbbc9bfmb8qv-ghc-9.12.4.20260614/bin/runghc-9.12.4.20260614
Using strip version 2.46 found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal</pre>

haskellPackages.mcp-hoogle
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.fFgQTJ9f96/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.fFgQTJ9f96/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/sr5bv38z5xznj26gaq3nfq3q4gz2gkls-mcp-hoogle-0.2.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/xzmv44sf0f2gkqr9yqxv3asv846szjzc-mcp-hoogle-0.2.0-doc/share/doc/mcp-hoogle-0.2.0 --with-gcc=gcc --package-db=/build/tmp.fFgQTJ9f96/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring mcp-hoogle-0.2.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    optparse-applicative &gt;=0.16 &amp;&amp; &lt;0.19
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-4e76:Distribution.Simple.Configure
</pre>
