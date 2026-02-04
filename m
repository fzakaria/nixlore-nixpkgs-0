From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Wed, 04 Feb 2026 16:56:42 +0000
Message-ID: <479504.c3848599691@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3848599691
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479504`
Commit: `6c005cdee953b61103bc0e627e091e553887ae84`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.symbolic-regression
- haskellPackages.symbolic-regression.doc

  :white_check_mark: 9 packages built:

- haskell.package-list
- haskellPackages.dataframe
- haskellPackages.dataframe-hasktorch
- haskellPackages.dataframe-hasktorch.doc
- haskellPackages.dataframe-persistent
- haskellPackages.dataframe-persistent.doc
- haskellPackages.dataframe.doc
- haskellPackages.ihaskell-dataframe
- haskellPackages.ihaskell-dataframe.doc

---

Error logs: `x86_64-linux`

haskellPackages.symbolic-regression
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.xh4wFQSt0T/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.xh4wFQSt0T/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/jp4j2f8c63lyji47vr7i0vpn15n6v9m8-symbolic-regression-0.1.0.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/0brpr3lgm98wlblyvpnrkgj0zbnqmd99-symbolic-regression-0.1.0.2-doc/share/doc/symbolic-regression-0.1.0.2 --with-gcc=gcc --package-db=/build/tmp.xh4wFQSt0T/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/z2903hglhpxv4hyczli0ncdf09wmma92-ncurses-6.6/lib --extra-lib-dirs=/nix/store/s644cyhhkg9zjgk924ap5wwr96jn71d3-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/wf2yfa70lv7n5mg839h7i84ci73v9n37-elfutils-0.194/lib --extra-lib-dirs=/nix/store/c5p8phmycgqjfrwzf0cpc740b6gvdac5-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/h0x0p1ikp9svk1ri7xxacaczqawyz4sm-numactl-2.0.18/lib
Using Parsec parser
Configuring symbolic-regression-0.1.0.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    dataframe &gt;=0.4 &amp;&amp; &lt;0.5, srtree &gt;=2.0.1.6 &amp;&amp; &lt;3
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-1719:Distribution.Simple.Configure
</pre>
