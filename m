From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: don't leak build date or build host kernel version
Date: Tue, 24 Nov 2026 17:26:31 +0000
Message-ID: <589724.c7139199183@nixpkgs.nixlore.dev>
In-Reply-To: <589724@nixpkgs.nixlore.dev>
References: <589724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589724#issuecomment-7139199183
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589724`
Commit: `fd96e3430e2dc9e57ade73695d9130a4b473f363`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- haskellPackages.grisette
- haskellPackages.grisette.doc
- isabelle
- isabelle-components.isabelle-linter
- tlaps

  :white_check_mark: 34 packages built:

- bitwuzla
- cadical
- cadical.dev
- cadical.lib
- cadical_2
- cadical_2.dev
- cadical_2.lib
- cvc5
- haskellPackages.crackNum
- haskellPackages.crackNum.data
- haskellPackages.crackNum.doc
- haskellPackages.linearEqSolver
- haskellPackages.linearEqSolver.doc
- haskellPackages.sbv
- haskellPackages.sbv.data
- haskellPackages.sbv.doc
- key
- klee
- lean (lean4)
- leanPackages.Cli
- leanPackages.LeanSearchClient
- leanPackages.Qq
- leanPackages.aesop
- leanPackages.batteries
- leanPackages.importGraph
- leanPackages.lean4
- leanPackages.mathlib__archive
- leanPackages.plausible
- leanPackages.proofwidgets
- python313Packages.stp
- python313Packages.stp.dev
- stp (python314Packages.stp)
- stp.dev (python314Packages.stp.dev)
- tests.lake.weak-minimax

---

Error logs: `x86_64-linux`

haskellPackages.grisette
<pre>Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.u3l9rde2Zn/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.u3l9rde2Zn/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/rl86y7zlavvgig9nv134j1hvvir4ivp2-grisette-0.13.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/53g08gs50zfh0flj8v62av8f8fx6md8m-grisette-0.13.0.1-doc/share/doc/grisette-0.13.0.1 --with-gcc=gcc --package-db=/build/tmp.u3l9rde2Zn/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/lib
Using Parsec parser
Configuring grisette-0.13.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    doctest &gt;=0.18.2 &amp;&amp; &lt;0.25,
    parallel &gt;=3.2.2 &amp;&amp; &lt;3.3,
    sbv &gt;=8.17 &amp;&amp; &lt;13
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-bb32:Distribution.Simple.Configure
</pre>
