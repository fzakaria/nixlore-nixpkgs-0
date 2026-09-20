From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.patch: patch bounds
Date: Sun, 20 Sep 2026 10:49:25 +0000
Message-ID: <565191.c5749328755@nixpkgs.nixlore.dev>
In-Reply-To: <565191@nixpkgs.nixlore.dev>
References: <565191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565191#issuecomment-5749328755
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565191 --additional-package haskell.packages.ghc914.patch`
Commit: `f303b35faaa44fba0641cc8bf75ade02856267f8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskell.packages.ghc914.patch
- haskellPackages.changeset-reflex
- haskellPackages.reflex-classhss
- haskellPackages.reflex-process

  :white_check_mark: 13 packages built:

- haskellPackages.monoid-map
- haskellPackages.patch
- haskellPackages.reflex
- haskellPackages.reflex-dom-core
- haskellPackages.reflex-dom-ionic
- haskellPackages.reflex-dom-th
- haskellPackages.reflex-fsnotify
- haskellPackages.reflex-gadt-api
- haskellPackages.reflex-gloss
- haskellPackages.reflex-potatoes
- haskellPackages.reflex-test-host
- haskellPackages.reflex-vty
- haskellPackages.vessel

---

haskell.packages.ghc914.patch
<pre>applying patch /nix/store/5vfa6j9h0jpyjbyl355svhdc9r39rbxd-bump-bounds.patch
patching file patch.cabal
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.IE9zadKHa0/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.IE9zadKHa0/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/da8qzpw0839q9afxvhr0cwi6bygn8icv-patch-0.0.8.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/xvs39nbsggs1d5zr7cq8l7x5f5f6m41n-patch-0.0.8.4-doc/share/doc/patch-0.0.8.4 --with-gcc=gcc --package-db=/build/tmp.IE9zadKHa0/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/51hxzq3l1qd4gy0r4safnj1y9s0hgs68-ncurses-6.6/lib --extra-lib-dirs=/nix/store/3r5wfb1dl3sfknvy1yringvmap0hxj4r-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/dyxcy223n2jch1kdf35wxcc39qmz8if5-elfutils-0.195/lib --extra-lib-dirs=/nix/store/jxd26cx6cgbjzal3mzw0vcv8pqdbh0bb-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/fcnnn4w7sxx96liivqdsm1alwyh9x00d-numactl-2.0.18/lib
Using Parsec parser
Configuring patch-0.0.8.4...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    containers &gt;=0.6 &amp;&amp; &lt;0.8 (installed: 0.8)
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1620:11 in Cabal-3.16.0.0-d30e:Distribution.Simple.Configure
</pre>

haskellPackages.reflex-process
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Dx0kWfLAUg/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Dx0kWfLAUg/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/fc7a6z489zz26sf0xd757d7yh2sq4fr7-reflex-process-0.3.3.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/vi28l00q8478imimyssi14bdypc00yyh-reflex-process-0.3.3.2-doc/share/doc/reflex-process-0.3.3.2 --with-gcc=gcc --package-db=/build/tmp.Dx0kWfLAUg/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/51hxzq3l1qd4gy0r4safnj1y9s0hgs68-ncurses-6.6/lib --extra-lib-dirs=/nix/store/3r5wfb1dl3sfknvy1yringvmap0hxj4r-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/dyxcy223n2jch1kdf35wxcc39qmz8if5-elfutils-0.195/lib --extra-lib-dirs=/nix/store/jxd26cx6cgbjzal3mzw0vcv8pqdbh0bb-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/fcnnn4w7sxx96liivqdsm1alwyh9x00d-numactl-2.0.18/lib
Using Parsec parser
Configuring reflex-process-0.3.3.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    reflex-vty &gt;=0.2 &amp;&amp; &lt;0.7
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-44e1:Distribution.Simple.Configure
</pre>
