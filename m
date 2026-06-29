From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.optics: pick patches that make test suite pass with 9.12
Date: Mon, 29 Jun 2026 17:56:46 +0000
Message-ID: <536009.c4835481072@nixpkgs.nixlore.dev>
In-Reply-To: <536009@nixpkgs.nixlore.dev>
References: <536009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536009#issuecomment-4835481072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536009`
Commit: `b2917ab701dd05fbe9d7854d2547740839be5528`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- echidna
- haskellPackages.calamity-commands
- haskellPackages.gbnet-hs
- haskellPackages.inf-backprop
- haskellPackages.records-edsl
- haskellPackages.records-edsl-deriving-quickcheck

  :white_check_mark: 20 packages built:

- haskellPackages.bowtie
- haskellPackages.css-parser
- haskellPackages.little-logger
- haskellPackages.little-rio
- haskellPackages.optics
- haskellPackages.records-edsl-core
- haskellPackages.records-edsl-deriving-aeson
- haskellPackages.records-edsl-deriving-openapi3
- haskellPackages.records-edsl-deriving-optics
- haskellPackages.reorder-expression
- haskellPackages.wikimusic-model-hs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build, lixPackageSets.stable.nix-fast-build)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull, lixPackageSets.stable.nixpkgs-reviewFull)
- lixPackageSets.lix_2_94.nix-fast-build
- lixPackageSets.lix_2_94.nixpkgs-reviewFull
- nix-fast-build
- nix-output-monitor
- nixpkgs-reviewFull

---

haskellPackages.gbnet-hs
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.hAFVnnpUYX/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.hAFVnnpUYX/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/m2x6gq3d9y1dpg2sn5xlm2h515nsyf6i-gbnet-hs-0.2.6.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/f7y3zvvkpvqxlplnhrwbvnr6hq5rrdir-gbnet-hs-0.2.6.0-doc/share/doc/gbnet-hs-0.2.6.0 --with-gcc=gcc --package-db=/build/tmp.hAFVnnpUYX/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/mxq1r9w2w2y9lsqb5fkcyb5xbbki1n57-ncurses-6.6/lib --extra-lib-dirs=/nix/store/chc8cxmnqxgnf4i0y89m292wm6290qsy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib --extra-lib-dirs=/nix/store/0zc8py7pvw9wbfyym6204ddam722w7rj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/g87r0ymgwasv3m4m4n6yplaclnll9zfn-numactl-2.0.18/lib
Using Parsec parser
Configuring gbnet-hs-0.2.6.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14 &amp;&amp; &lt;2.16, template-haskell &gt;=2.18 &amp;&amp; &lt;2.23
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8b20:Distribution.Simple.Configure
</pre>

haskellPackages.records-edsl-deriving-quickcheck
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.GZJObWMYFb/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.GZJObWMYFb/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/hv2dalxi2hnyf6iy5bqxrjyy3ag5dag2-records-edsl-deriving-quickcheck-0.1.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/i6qaqak10xn2s6jwqcc7d0ld9v46llsf-records-edsl-deriving-quickcheck-0.1.0-doc/share/doc/records-edsl-deriving-quickcheck-0.1.0 --with-gcc=gcc --package-db=/build/tmp.GZJObWMYFb/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/mxq1r9w2w2y9lsqb5fkcyb5xbbki1n57-ncurses-6.6/lib --extra-lib-dirs=/nix/store/chc8cxmnqxgnf4i0y89m292wm6290qsy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/a8phd5lf9wrzgz9mrsg4y3rp7si1yakz-elfutils-0.194/lib --extra-lib-dirs=/nix/store/0zc8py7pvw9wbfyym6204ddam722w7rj-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/g87r0ymgwasv3m4m4n6yplaclnll9zfn-numactl-2.0.18/lib
Using Parsec parser
Configuring records-edsl-deriving-quickcheck-0.1.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &lt;2.16
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-8b20:Distribution.Simple.Configure
</pre>
