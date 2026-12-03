From: "Llamato" <Llamato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fourmolu: 0.19.0.1 -> 0.21.0.0
Date: Thu, 03 Dec 2026 23:06:22 +0000
Message-ID: <597242.c7395106599@nixpkgs.nixlore.dev>
In-Reply-To: <597242@nixpkgs.nixlore.dev>
References: <597242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597242#issuecomment-7395106599
X-GitHub-Login: Llamato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597242`
Commit: `60f2bfd2a4619664d56e6978ecd8c48759d5c6d7`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskell-language-server
- haskell.packages.ghc910.haskell-language-server
- haskellPackages.haskell-language-server (haskell.packages.ghc912.haskell-language-server)

  :white_check_mark: 3 packages built:

- fourmolu
- haskell.package-list
- haskellPackages.fourmolu

---

haskell.packages.ghc910.haskell-language-server
<pre>patching file haskell-language-server.cabal
Hunk #1 succeeded at 1503 (offset -2 lines).
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.OmFiLpuSOl/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.OmFiLpuSOl/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/gll95mpl1d1syq9vch0hwfs9v4ii4glz-haskell-language-server-2.15.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.OmFiLpuSOl/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/gll95mpl1d1syq9vch0hwfs9v4ii4glz-haskell-language-server-2.15.0.0/lib/ghc-9.10.3/lib/haskell-language-server-2.15.0.0 --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping -f-hlint --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/jjhddcjmc0b01cc65havw6kxps3bbil2-ghc-9.10.3/lib
Using Parsec parser
Configuring haskell-language-server-2.15.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    fourmolu &gt;=0.14 &amp;&amp; &lt;0.21
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-8deb:Distribution.Simple.Configure
</pre>

haskellPackages.haskell-language-server
<pre>patching file haskell-language-server.cabal
Hunk #1 succeeded at 1503 (offset -2 lines).
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.34zJqtNCvt/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.34zJqtNCvt/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/cdmaa6s33ifwc2x2sm0nkn87rkwlnvzk-haskell-language-server-2.15.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.34zJqtNCvt/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/cdmaa6s33ifwc2x2sm0nkn87rkwlnvzk-haskell-language-server-2.15.0.0/lib/ghc-9.12.4.20261102/lib/haskell-language-server-2.15.0.0 --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-fobject-determinism --extra-lib-dirs=/nix/store/nggxyzmhlyxk39byfkzcfvs1jp0dswci-ncurses-6.6/lib --extra-lib-dirs=/nix/store/lb2n00r7q8wjx0xxrkmr4iv8xwpraa76-libffi-3.8.0/lib --extra-lib-dirs=/nix/store/xqridqslfb0x90d29nnqjbd0vzbvg883-elfutils-0.195/lib --extra-lib-dirs=/nix/store/kyjdiyq25c7qpahmc4iz8j92vxm3920m-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8j4ybva1c7l7lc23k6hhashdn8iclwps-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/lib
Using Parsec parser
Configuring haskell-language-server-2.15.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    fourmolu &gt;=0.14 &amp;&amp; &lt;0.21
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1600:11 in Cabal-3.14.2.0-bb32:Distribution.Simple.Configure
</pre>
