From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.haskell-language-server: fix or bump deps
Date: Sat, 30 May 2026 09:13:47 +0000
Message-ID: <525752.c4582387412@nixpkgs.nixlore.dev>
In-Reply-To: <525752@nixpkgs.nixlore.dev>
References: <525752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525752#issuecomment-4582387412
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525752`
Commit: `d342db28d1cf3ba66b678bb370adc08113662642`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- dhall-lsp-server
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server
- haskellPackages.dhall-lsp-server
- haskellPackages.dhall-lsp-server.doc
- haskellPackages.hls-test-utils
- haskellPackages.hls-test-utils.doc
- haskellPackages.lsp-client
- haskellPackages.lsp-client.doc

  :white_check_mark: 12 packages built:

- haskell-language-server
- haskell.package-list
- haskellPackages.haskell-language-server (haskell.packages.ghc912.haskell-language-server)
- haskellPackages.ghcide
- haskellPackages.ghcide.doc
- haskellPackages.haskell-debug-adapter
- haskellPackages.haskell-debug-adapter.doc
- haskellPackages.hls-plugin-api
- haskellPackages.hls-plugin-api.doc
- haskellPackages.stylish-haskell
- haskellPackages.stylish-haskell.doc
- stylish-haskell

---

Error logs: `x86_64-linux`

dhall-lsp-server
<pre>applying patch /nix/store/wlk95ff9w6nfpc4080h4czxf6c1xc4hc-dhall-lsp-server-text-2.1.2.patch
patching file src/Dhall/LSP/Util.hs
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.FIBL9TqNqB/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.FIBL9TqNqB/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/6dvgi7ifqjfwg10gglh7b7yhik2kxfds-dhall-lsp-server-1.1.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.FIBL9TqNqB/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring dhall-lsp-server-1.1.4...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    lsp &gt;=2.1.0.0 &amp;&amp; &lt;2.8
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-33a2:Distribution.Simple.Configure
</pre>

haskellPackages.dhall-lsp-server
<pre>applying patch /nix/store/wlk95ff9w6nfpc4080h4czxf6c1xc4hc-dhall-lsp-server-text-2.1.2.patch
patching file src/Dhall/LSP/Util.hs
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.q0B4MQE3GJ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.q0B4MQE3GJ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/3mzqhaiv74cb7j63rclrq8843szmvlb9-dhall-lsp-server-1.1.4 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/kqj8z2vngv5jcjrzb7fi9zf3w1882iwk-dhall-lsp-server-1.1.4-doc/share/doc/dhall-lsp-server-1.1.4 --with-gcc=gcc --package-db=/build/tmp.q0B4MQE3GJ/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring dhall-lsp-server-1.1.4...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    lsp &gt;=2.1.0.0 &amp;&amp; &lt;2.8
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-33a2:Distribution.Simple.Configure
</pre>

haskellPackages.hls-test-utils
<pre>No haskell-suite-pkg found
No hmake found
Using hpc version 0.69 found on system at:
/nix/store/7jzz98fmf3cpx3m06m8dj62xjkahpzq9-ghc-9.12.3/bin/hpc-ghc-9.12.3
Using hsc2hs version 0.68.10 found on system at:
/nix/store/7jzz98fmf3cpx3m06m8dj62xjkahpzq9-ghc-9.12.3/bin/hsc2hs-ghc-9.12.3
Using hscolour version 1.25 found on system at:
/nix/store/id6b7air4br4mdhl5w8x4migiakfl8bg-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.12.3 found on system at:
/nix/store/7jzz98fmf3cpx3m06m8dj62xjkahpzq9-ghc-9.12.3/bin/runghc-9.12.3
Using strip version 2.46 found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal</pre>

haskellPackages.lsp-client
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.n8f5bxgbbJ/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.n8f5bxgbbJ/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/bq8kkz4mlm7bz15v6vn15v97jwfgc84r-lsp-client-0.4.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/s0ggq5nl6zqwka8khmwh09vfdqlpq3h7-lsp-client-0.4.0.0-doc/share/doc/lsp-client-0.4.0.0 --with-gcc=gcc --package-db=/build/tmp.n8f5bxgbbJ/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring lsp-client-0.4.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    lsp &gt;=2.7 &amp;&amp; &lt;2.8, lsp-types &gt;=2.3 &amp;&amp; &lt;2.4
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-33a2:Distribution.Simple.Configure
</pre>
