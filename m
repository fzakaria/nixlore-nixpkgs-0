From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hasktorch: jailbreak
Date: Tue, 25 Aug 2026 16:18:51 +0000
Message-ID: <554074.c5413372749@nixpkgs.nixlore.dev>
In-Reply-To: <554074@nixpkgs.nixlore.dev>
References: <554074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554074#issuecomment-5413372749
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554074`
Commit: `039e7d4321a61a30567f071de51c607715a21109`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- haskellPackages.clash-lib-hedgehog

  :white_check_mark: 9 packages built:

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
setupCompileFlags: -package-db=/build/tmp.o1rUKueEwh/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.o1rUKueEwh/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/iprw0zb84rd82dm96bzsx8gns8g4nvy4-clash-lib-hedgehog-1.8.5 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/l1gxcv1zbhc9s7i2gzxnh4gna437hsrw-clash-lib-hedgehog-1.8.5-doc/share/doc/clash-lib-hedgehog-1.8.5 --with-gcc=gcc --package-db=/build/tmp.o1rUKueEwh/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/zlvs6miv8wfki399pmxri7x0sjd3429c-ncurses-6.6/lib --extra-lib-dirs=/nix/store/wflv43s0i42ysmjvw1hiw4vdiidfzwnn-libffi-3.7.1/lib --extra-lib-dirs=/nix/store/6ppdi802js8s56d0nwxwi6jkdxpzqvv1-elfutils-0.195/lib --extra-lib-dirs=/nix/store/4ivj7cm6rr1pj1zhr30bcl1jn6815pr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/pyb9nq71p3qwhy7v4vkbaayvr12i2pgk-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/v8wjph28kjjmpn9f0qgfjmq44vg1g85x-ghc-9.12.4.20260713/lib
Using Parsec parser
Configuring clash-lib-hedgehog-1.8.5...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    clash-lib ==1.8.5, ghc &gt;=8.6.0 &amp;&amp; &lt;9.11, hedgehog &gt;=1.0.3 &amp;&amp; &lt;1.6
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-5f2a:Distribution.Simple.Configure
</pre>
