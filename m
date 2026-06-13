From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages/fused-effects: jailbreak because of too tight hedgedoc dep
Date: Sat, 13 Jun 2026 12:48:56 +0000
Message-ID: <531331.c4698563854@nixpkgs.nixlore.dev>
In-Reply-To: <531331@nixpkgs.nixlore.dev>
References: <531331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531331#issuecomment-4698563854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531331`
Commit: `3c4f10205ced699fbf169c0503616980872df625`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.changeset-fused-effects
- haskellPackages.fused-effects-random
- haskellPackages.unclogging
- haskellPackages.valiant-fused-effects

  :white_check_mark: 8 packages built:

- haskellPackages.fused-effects
- haskellPackages.fused-effects-lens
- haskellPackages.fused-effects-logger
- haskellPackages.fused-effects-optics
- haskellPackages.fused-effects-readline
- haskellPackages.hinit
- haskellPackages.monadic-bang
- hinit

---

Error logs: `x86_64-linux`

haskellPackages.changeset-fused-effects
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.izgQjoD60w/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.izgQjoD60w/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/jpxqrjvb9b611qg962v2zhpvx83dylhf-changeset-fused-effects-0.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/lj782qj162qkv6zys5c3irqdjvwqn9wq-changeset-fused-effects-0.2.1-doc/share/doc/changeset-fused-effects-0.2.1 --with-gcc=gcc --package-db=/build/tmp.izgQjoD60w/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring changeset-fused-effects-0.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    changeset ==0.2.1, falsify &gt;=0.2 &amp;&amp; &lt;0.3, tasty &gt;=1.4.2 &amp;&amp; &lt;1.5
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6099:Distribution.Simple.Configure
</pre>

haskellPackages.fused-effects-random
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.bwNTQH6ZuN/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.bwNTQH6ZuN/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/7bsva6527f7b0vqnjmhb7r7iya0d00x7-fused-effects-random-1.1.0.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/6i4a4zyr400irn8khg4nqwag3716nr5i-fused-effects-random-1.1.0.1-doc/share/doc/fused-effects-random-1.1.0.1 --with-gcc=gcc --package-db=/build/tmp.bwNTQH6ZuN/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring fused-effects-random-1.1.0.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    random &gt;=1.1 &amp;&amp; &lt;1.3
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6099:Distribution.Simple.Configure
</pre>

haskellPackages.unclogging
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.tyLSRYzhtY/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.tyLSRYzhtY/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/z2153imqzymvsvwzzis464hrx2lk76xb-unclogging-0.1.0.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/1xv9lxs3gsp0vdv8hclkjcfwm761nfzp-unclogging-0.1.0.3-doc/share/doc/unclogging-0.1.0.3 --with-gcc=gcc --package-db=/build/tmp.tyLSRYzhtY/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring unclogging-0.1.0.3...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    template-haskell &lt;2.23
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-6099:Distribution.Simple.Configure
</pre>
