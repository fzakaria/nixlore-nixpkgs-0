From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hasktorch: jailbreak
Date: Wed, 19 Aug 2026 02:02:03 +0000
Message-ID: <554074.c5336604938@nixpkgs.nixlore.dev>
In-Reply-To: <554074@nixpkgs.nixlore.dev>
References: <554074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554074#issuecomment-5336604938
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554074`
Commit: `065ff8726d9b8ff4ad716555b81d102dae97ba43`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.clash-lib-hedgehog
- haskellPackages.steeloverseer

  :white_check_mark: 10 packages built:

- haskell.package-list
- haskellPackages.clash-ghc
- haskellPackages.clash-lib
- haskellPackages.clash-prelude
- haskellPackages.clash-prelude-hedgehog
- haskellPackages.clash-shake
- haskellPackages.clash-shockwaves
- haskellPackages.dataframe-hasktorch
- haskellPackages.ghc-typelits-extra
- haskellPackages.hasktorch

---

haskellPackages.clash-lib-hedgehog
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.v9NAkM9cS8/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.v9NAkM9cS8/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/iprw0zb84rd82dm96bzsx8gns8g4nvy4-clash-lib-hedgehog-1.8.5 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/l1gxcv1zbhc9s7i2gzxnh4gna437hsrw-clash-lib-hedgehog-1.8.5-doc/share/doc/clash-lib-hedgehog-1.8.5 --with-gcc=gcc --package-db=/build/tmp.v9NAkM9cS8/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib --extra-lib-dirs=/nix/store/wflv43s0i42ysmjvw1hiw4vdiidfzwnn-libffi-3.7.1/lib --extra-lib-dirs=/nix/store/6ppdi802js8s56d0nwxwi6jkdxpzqvv1-elfutils-0.195/lib --extra-lib-dirs=/nix/store/4ivj7cm6rr1pj1zhr30bcl1jn6815pr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/pyb9nq71p3qwhy7v4vkbaayvr12i2pgk-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/v8wjph28kjjmpn9f0qgfjmq44vg1g85x-ghc-9.12.4.20260713/lib
Using Parsec parser
Configuring clash-lib-hedgehog-1.8.5...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    clash-lib ==1.8.5, ghc &gt;=8.6.0 &amp;&amp; &lt;9.11, hedgehog &gt;=1.0.3 &amp;&amp; &lt;1.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5f2a:Distribution.Simple.Configure
</pre>

haskellPackages.steeloverseer
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.OuZ2JYFbLB/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.OuZ2JYFbLB/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/8fcmp6s6yc7m7h2lcq96k5y3w18km40p-steeloverseer-2.1.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/xq3dhzq4qimvzsdkpz1fh7miifrmws9l-steeloverseer-2.1.1.0-doc/share/doc/steeloverseer-2.1.1.0 --with-gcc=gcc --package-db=/build/tmp.OuZ2JYFbLB/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib --extra-lib-dirs=/nix/store/wflv43s0i42ysmjvw1hiw4vdiidfzwnn-libffi-3.7.1/lib --extra-lib-dirs=/nix/store/6ppdi802js8s56d0nwxwi6jkdxpzqvv1-elfutils-0.195/lib --extra-lib-dirs=/nix/store/4ivj7cm6rr1pj1zhr30bcl1jn6815pr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/pyb9nq71p3qwhy7v4vkbaayvr12i2pgk-numactl-2.0.18/lib
Using Parsec parser
Configuring steeloverseer-2.1.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    fsnotify &gt;=0.3 &amp;&amp; &lt;0.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5f2a:Distribution.Simple.Configure
</pre>
