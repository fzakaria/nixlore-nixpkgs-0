From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hledger: 1.43.2 -> 1.50.2
Date: Sat, 18 Oct 2025 22:55:11 +0000
Message-ID: <453350.c3419030922@nixpkgs.nixlore.dev>
In-Reply-To: <453350@nixpkgs.nixlore.dev>
References: <453350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453350#issuecomment-3419030922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453350`
Commit: `e616a23a7fff1a4bbc9aec3f0632730dcfef527d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskellPackages.hledger-iadd
- haskellPackages.hledger-iadd.doc
- hledger-iadd

  :white_check_mark: 13 packages built:

- haskell.package-list
- haskellPackages.hledger-interest
- haskellPackages.hledger-interest.doc
- haskellPackages.hledger-stockquotes
- haskellPackages.hledger-stockquotes.doc
- hledger-check-fancyassertions
- hledger-interest
- hledger-utils (python313Packages.hledger-utils)
- hledger-utils.dist (python313Packages.hledger-utils.dist)
- ledger-autosync
- ledger-autosync.dist
- python312Packages.hledger-utils
- python312Packages.hledger-utils.dist

---

Error logs: `x86_64-linux`

haskellPackages.hledger-iadd
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Replace Cabal file with edited version from mirror://hackage/hledger-iadd-1.3.21/revision/11.cabal.
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.u0X5icFMFA/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.u0X5icFMFA/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/qwf0zjqy47cb6cbhl5az3ig9m07bhd7z-hledger-iadd-1.3.21 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/6z0awr6m79lzxmvjmg2aplq1j23szs5y-hledger-iadd-1.3.21-doc/share/doc/hledger-iadd-1.3.21 --with-gcc=gcc --package-db=/build/tmp.u0X5icFMFA/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/lm4wm3f4ynilxw8yvgqq0hj2ng8ky9xy-ncurses-6.5/lib --extra-lib-dirs=/nix/store/jwjf14rgh6ms0vn2c4qvx2b6h97cg3ps-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/5vlqyz0yh8rgb81m58kq3qjn6d5qabmn-elfutils-0.193/lib --extra-lib-dirs=/nix/store/k8bqvzzw3xll9sjkai15skrj7ab4f8gg-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18/lib
Using Parsec parser
Configuring hledger-iadd-1.3.21...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hledger-lib &gt;=1.33 &amp;&amp; &lt;1.44
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-9b2d:Distribution.Simple.Configure
</pre>

hledger-iadd
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Replace Cabal file with edited version from mirror://hackage/hledger-iadd-1.3.21/revision/11.cabal.
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.VaGeEcMThc/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.VaGeEcMThc/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/h12837clqdjgys3y7rj72p4k47hkqkm7-hledger-iadd-1.3.21 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.VaGeEcMThc/package.conf.d --ghc-option=-j12 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/lm4wm3f4ynilxw8yvgqq0hj2ng8ky9xy-ncurses-6.5/lib --extra-lib-dirs=/nix/store/jwjf14rgh6ms0vn2c4qvx2b6h97cg3ps-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/5vlqyz0yh8rgb81m58kq3qjn6d5qabmn-elfutils-0.193/lib --extra-lib-dirs=/nix/store/k8bqvzzw3xll9sjkai15skrj7ab4f8gg-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/w6qs78naqpp32ffdknxa9vdp4z1r4v9r-numactl-2.0.18/lib
Using Parsec parser
Configuring hledger-iadd-1.3.21...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hledger-lib &gt;=1.33 &amp;&amp; &lt;1.44
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-9b2d:Distribution.Simple.Configure
</pre>
