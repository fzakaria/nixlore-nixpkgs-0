From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Mon, 23 Feb 2026 15:23:10 +0000
Message-ID: <479504.c3945404308@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3945404308
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479504`
Commit: `ade72069e8cbb7db28078ba164722027a0d038eb`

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
setupCompileFlags: -package-db=/build/tmp.lofaHdrchd/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.lofaHdrchd/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/siap1ml9x424r05axf8f9ysdi78yn1g0-symbolic-regression-0.1.0.2 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/gbda1r2dpw0qngmzn14375cas6sd6i2l-symbolic-regression-0.1.0.2-doc/share/doc/symbolic-regression-0.1.0.2 --with-gcc=gcc --package-db=/build/tmp.lofaHdrchd/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/5qrvz1d1f813wcw6b752d4daaqxxbd1r-ncurses-6.6/lib --extra-lib-dirs=/nix/store/5mnq195cx3cagnpbbvf5ncbp4fjgy0sz-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/588hnj4f64i2bbdjk1mjzif778dk4zp4-elfutils-0.194/lib --extra-lib-dirs=/nix/store/wqikjqrnbynh44y0nfr16ynyq1g891wf-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/hddsa82i6slh4saws93hj7aaaym2ir1b-numactl-2.0.18/lib
Using Parsec parser
Configuring symbolic-regression-0.1.0.2...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    dataframe &gt;=0.4 &amp;&amp; &lt;0.5, srtree &gt;=2.0.1.6 &amp;&amp; &lt;3
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7e3b:Distribution.Simple.Configure
</pre>
