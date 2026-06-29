From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphviz: allow QuickCheck 2.16
Date: Mon, 29 Jun 2026 17:54:01 +0000
Message-ID: <536737.c4835460474@nixpkgs.nixlore.dev>
In-Reply-To: <536737@nixpkgs.nixlore.dev>
References: <536737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536737#issuecomment-4835460474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536737`
Commit: `26066e1e2b251be50cc75126d996fff22cec71a9`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- haskellPackages.GenZ
- haskellPackages.hopenpgp-tools
- haskellPackages.inf-backprop
- haskellPackages.ogma-cli
- haskellPackages.ogma-core

  :white_check_mark: 14 packages built:

- autosubst2
- haskellPackages.Zora
- haskellPackages.diagrams-graphviz
- haskellPackages.dot2graphml
- haskellPackages.ghc-vis
- haskellPackages.graphite
- haskellPackages.graphviz
- haskellPackages.mathgenealogy
- haskellPackages.prettyprinter-graphviz
- haskellPackages.scenegraph
- haskellPackages.simple-expr
- haskellPackages.stacked-dag
- haskellPackages.xdot
- tamarin-prover

---

haskellPackages.GenZ
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/r17inlkk0v29dyihy9zvlal4jvjhy0ld-GenZ-0.1.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/7z7kxjk3zwfxnl9fsl1pv5bqwfhz57sq-GenZ-0.1.0.0-doc/share/doc/GenZ-0.1.0.0 --with-gcc=gcc --package-db=/build/tmp.A1SmNgRIgA/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/mxq1r9w2w2y9lsqb5fkcyb5xbbki1n57-ncurses-6.6/lib --extra-lib-dirs=/nix/store/chc8cxmnqxgnf4i0y89m292wm6290qsy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib --extra-lib-dirs=/nix/store/0zc8py7pvw9wbfyym6204ddam722w7rj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/g87r0ymgwasv3m4m4n6yplaclnll9zfn-numactl-2.0.18/lib
Using Parsec parser
Configuring GenZ-0.1.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14.3 &amp;&amp; &lt;2.15,
    bytestring &gt;=0.11.5 &amp;&amp; &lt;0.12,
    containers &gt;=0.6.7 &amp;&amp; &lt;0.7,
    filepath &gt;=1.4.2 &amp;&amp; &lt;1.5,
    optparse-applicative &gt;=0.17.1 &amp;&amp; &lt;0.18,
    scotty &gt;=0.12 &amp;&amp; &lt;0.13,
    template-haskell &gt;=2.19.0 &amp;&amp; &lt;2.21,
    text &gt;=2.0.2 &amp;&amp; &lt;2.1
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8b20:Distribution.Simple.Configure
</pre>
