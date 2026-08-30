From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-static: patch to use ram over memory
Date: Sun, 30 Aug 2026 19:30:25 +0000
Message-ID: <552197.c5470791218@nixpkgs.nixlore.dev>
In-Reply-To: <552197@nixpkgs.nixlore.dev>
References: <552197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552197#issuecomment-5470791218
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552197`
Commit: `3f450dd19be66465faa202c6bed64ae04196a15e`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- datalad
- datalad-gooey (python314Packages.datalad-gooey)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- haskellPackages.hledger-web
- haskellPackages.yesod-auth-simple
- hledger-web
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.git-annex-adapter
- python313Packages.heudiconv
- python314Packages.datalad
- python314Packages.datalad-next
- python314Packages.git-annex-adapter
- python314Packages.heudiconv
- tamarin-prover

  :white_check_mark: 4 packages built:

- haskellPackages.classy-prelude-yesod
- haskellPackages.fluffy
- haskellPackages.yesod-middleware-csp
- haskellPackages.yesod-static

---

Error logs: `x86_64-linux`

git-annex
<pre>[245 of 757] Compiling Types.StallDetection ( Types/StallDetection.hs, dist/build/git-annex/git-annex-tmp/Types/StallDetection.o, dist/build/git-annex/git-annex-tmp/Types/StallDetection.dyn_o )
[246 of 757] Compiling Types.Distribution ( Types/Distribution.hs, dist/build/git-annex/git-annex-tmp/Types/Distribution.o, dist/build/git-annex/git-annex-tmp/Types/Distribution.dyn_o )
[247 of 757] Compiling Types.Difference ( Types/Difference.hs, dist/build/git-annex/git-annex-tmp/Types/Difference.o, dist/build/git-annex/git-annex-tmp/Types/Difference.dyn_o )
[248 of 757] Compiling Git.GCrypt       ( Git/GCrypt.hs, dist/build/git-annex/git-annex-tmp/Git/GCrypt.o, dist/build/git-annex/git-annex-tmp/Git/GCrypt.dyn_o )
[249 of 757] Compiling Git.CurrentRepo  ( Git/CurrentRepo.hs, dist/build/git-annex/git-annex-tmp/Git/CurrentRepo.o, dist/build/git-annex/git-annex-tmp/Git/CurrentRepo.dyn_o )
[250 of 757] Compiling Git.Credential   ( Git/Credential.hs, dist/build/git-annex/git-annex-tmp/Git/Credential.o, dist/build/git-annex/git-annex-tmp/Git/Credential.dyn_o )
Git/Credential.hs:23:1: warning: [8;;https://errors.haskell.org/messages/GHC-66111GHC-661118;;] [-Wunused-imports]
    The import of ‘Network.HTTP.Types.Header’ is redundant
      except perhaps to import instances from ‘Network.HTTP.Types.Header’
    To import instances alone, use: import Network.HTTP.Types.Header()
   |
23 | import Network.HTTP.Types.Header
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

[251 of 757] Compiling Git.ConfigTypes  ( Git/ConfigTypes.hs, dist/build/git-annex/git-annex-tmp/Git/ConfigTypes.o, dist/build/git-annex/git-annex-tmp/Git/ConfigTypes.dyn_o )
[252 of 757] Compiling Git.Branch       ( Git/Branch.hs, dist/build/git-annex/git-annex-tmp/Git/Branch.o, dist/build/git-annex/git-annex-tmp/Git/Branch.dyn_o )
[257 of 757] Compiling Git.Repair       ( Git/Repair.hs, dist/build/git-annex/git-annex-tmp/Git/Repair.o, dist/build/git-annex/git-annex-tmp/Git/Repair.dyn_o )
[258 of 757] Compiling Git.Merge        ( Git/Merge.hs, dist/build/git-annex/git-annex-tmp/Git/Merge.o, dist/build/git-annex/git-annex-tmp/Git/Merge.dyn_o )
[259 of 757] Compiling Git.AutoCorrect  ( Git/AutoCorrect.hs, dist/build/git-annex/git-annex-tmp/Git/AutoCorrect.o, dist/build/git-annex/git-annex-tmp/Git/AutoCorrect.dyn_o )
[695 of 757] Compiling Utility.Yesod    ( Utility/Yesod.hs, dist/build/git-annex/git-annex-tmp/Utility/Yesod.o, dist/build/git-annex/git-annex-tmp/Utility/Yesod.dyn_o )</pre>

haskellPackages.hledger-web
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.vJBsHyzymG/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.vJBsHyzymG/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/fg6hsqrdp08imfhrvjx5v9y3735j4zz1-hledger-web-1.52.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/in6z5dvjnfb63rc4l65gay9vrdmg0439-hledger-web-1.52.3-doc/share/doc/hledger-web-1.52.3 --with-gcc=gcc --package-db=/build/tmp.vJBsHyzymG/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/zz125vwahb637g5ckl046ll8fcqmc8pk-ncurses-6.6/lib --extra-lib-dirs=/nix/store/wb232z007b8qynidq89lli8lb2c4q0r4-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/3cfcygkbamw4b9snazj1xl4x5snhf62c-elfutils-0.195/lib --extra-lib-dirs=/nix/store/jwyskbj2mc7izs67ib2msydsh0vbnwl9-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/s8g1cy79c0rmzvxrj8qqslbzk31jh3a6-numactl-2.0.18/lib
Using Parsec parser
Configuring hledger-web-1.52.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    yesod-static &gt;=1.4 &amp;&amp; &lt;1.6.1.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6460:Distribution.Simple.Configure
</pre>

hledger-web
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.tyG45Wy8Bg/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.tyG45Wy8Bg/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/ln4b8npsarm40wh29b88mhay18p6g2ml-hledger-web-1.52.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.tyG45Wy8Bg/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/zz125vwahb637g5ckl046ll8fcqmc8pk-ncurses-6.6/lib --extra-lib-dirs=/nix/store/wb232z007b8qynidq89lli8lb2c4q0r4-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/3cfcygkbamw4b9snazj1xl4x5snhf62c-elfutils-0.195/lib --extra-lib-dirs=/nix/store/jwyskbj2mc7izs67ib2msydsh0vbnwl9-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/s8g1cy79c0rmzvxrj8qqslbzk31jh3a6-numactl-2.0.18/lib
Using Parsec parser
Configuring hledger-web-1.52.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    yesod-static &gt;=1.4 &amp;&amp; &lt;1.6.1.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6460:Distribution.Simple.Configure
</pre>
