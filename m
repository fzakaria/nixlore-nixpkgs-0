From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb: add duckdb C++ library as build dependency
Date: Thu, 26 Mar 2026 12:00:36 +0000
Message-ID: <503508.c4134058268@nixpkgs.nixlore.dev>
In-Reply-To: <503508@nixpkgs.nixlore.dev>
References: <503508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503508#issuecomment-4134058268
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503508`
Commit: `1e5d74e3ff5ab76652ae3dfcf2a1bd88ed91ee23`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- haskellPackages.HDBC-odbc
- haskellPackages.HDBC-odbc.doc
- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.duckdb-simple
- haskellPackages.duckdb-simple.doc
- haskellPackages.odbc
- haskellPackages.odbc.doc

  :white_check_mark: 3 packages built:

- haskell.package-list
- haskellPackages.duckdb-ffi
- haskellPackages.duckdb-ffi.doc

---

Error logs: `x86_64-linux`

haskellPackages.HDBC-odbc
<pre>/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/bin/hpc-ghc-9.10.3
Using hsc2hs version 0.68.10 found on system at:
/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/xk068qgb6r1x67q8gdlj0vb6m1kywxcb-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/71jpi5bf3l22gw0b56r8mfzlrxrrck1i-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.44 found on system at:
/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/kvmqv1jqv4792rsihf7yjc5kwk3d8z6x-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) C library: odbc
</pre>

haskellPackages.duckdb-simple
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.swKNKp9Rov/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.swKNKp9Rov/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/8dx8maaj9ismqbb62fl6m52f3y81xc6p-duckdb-simple-0.1.5.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/q6r89a7zg2vkkvrr4aia7npdqxy8wyg2-duckdb-simple-0.1.5.0-doc/share/doc/duckdb-simple-0.1.5.0 --with-gcc=gcc --package-db=/build/tmp.swKNKp9Rov/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/4zmr3iw5s719y5zz7h2dnym67x2i6n23-ncurses-6.6/lib --extra-lib-dirs=/nix/store/8zgy79sw0zjwfcfp78p883hkkdw0pdzs-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/6nrfjqgkbgwjrszrn9dfv5k7kj7vxxfk-elfutils-0.194/lib --extra-lib-dirs=/nix/store/9q9777l352qfg127kwbfilali7mcynr1-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/00p2pzg3i0bdlg9iab09jyr46lnvpi6n-numactl-2.0.18/lib
Using Parsec parser
Configuring duckdb-simple-0.1.5.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.14 &amp;&amp; &lt;2.15, tasty-quickcheck &gt;=0.10 &amp;&amp; &lt;0.11
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-ee02:Distribution.Simple.Configure
</pre>
