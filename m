From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Tue, 28 Oct 2025 09:45:58 +0000
Message-ID: <456151.c3455515910@nixpkgs.nixlore.dev>
In-Reply-To: <456151@nixpkgs.nixlore.dev>
References: <456151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456151#issuecomment-3455515910
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456151`
Commit: `c270d540baba9e132e3ad52a2e97b23126ad4cf1`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskell.packages.ghc94.haskell-language-server
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server

  :white_check_mark: 12 packages built:

- haskell-language-server
- haskell.package-list
- haskellPackages.haskell-language-server (haskell.packages.ghc910.haskell-language-server)
- haskell.packages.ghc912.haskell-language-server
- haskellPackages.ghcide
- haskellPackages.ghcide.doc
- haskellPackages.hiedb
- haskellPackages.hiedb.doc
- haskellPackages.hls-plugin-api
- haskellPackages.hls-plugin-api.doc
- haskellPackages.hls-test-utils
- haskellPackages.hls-test-utils.doc

---

Error logs: `x86_64-linux`

haskell.packages.ghc96.haskell-language-server
<pre>setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;haskell-language-server-2.12.0.0/test/wrapper/Main.hs&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.Vg5aqCW3Qd/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.Vg5aqCW3Qd/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/qvcdzmfn0gsy7yj95v2wkls980landzd-haskell-language-server-2.12.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.Vg5aqCW3Qd/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/qvcdzmfn0gsy7yj95v2wkls980landzd-haskell-language-server-2.12.0.0/lib/ghc-9.6.7/lib/haskell-language-server-2.12.0.0 --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/s58723hvjaaq0qs3h61mn64mwp7044wj-ncurses-6.5/lib --extra-lib-dirs=/nix/store/cyw33ds8cfwj1c6740llq1mzk4iinspp-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/9yyfg7f6d9v53cw7rn090d6dfsg3vld0-elfutils-0.193/lib --extra-lib-dirs=/nix/store/sd9c9h940yv36386mvyq2vqmyv80qnsc-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/krmgqvd5cgl3hvlq39blhhwp174gbp97-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/w7w2c8vjik9zzzkwlik09xpzf874ad07-ghc-9.6.7/lib
Using Parsec parser
Configuring haskell-language-server-2.12.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
markdown-unlit
</pre>

haskell.packages.ghc98.haskell-language-server
<pre>setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;haskell-language-server-2.12.0.0/test/wrapper/Main.hs&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.u1764WHrih/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /build/tmp.u1764WHrih/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/zijv70w187gd0lakidgghphl952p75ik-haskell-language-server-2.12.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.u1764WHrih/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/zijv70w187gd0lakidgghphl952p75ik-haskell-language-server-2.12.0.0/lib/ghc-9.8.4/lib/haskell-language-server-2.12.0.0 --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --enable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/s58723hvjaaq0qs3h61mn64mwp7044wj-ncurses-6.5/lib --extra-lib-dirs=/nix/store/cyw33ds8cfwj1c6740llq1mzk4iinspp-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/9yyfg7f6d9v53cw7rn090d6dfsg3vld0-elfutils-0.193/lib --extra-lib-dirs=/nix/store/sd9c9h940yv36386mvyq2vqmyv80qnsc-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/krmgqvd5cgl3hvlq39blhhwp174gbp97-numactl-2.0.18/lib --extra-lib-dirs=/nix/store/djplfvrs3irr54rk1327nlngvh23gl6r-ghc-9.8.4/lib
Using Parsec parser
Configuring haskell-language-server-2.12.0.0...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-a746:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
markdown-unlit
</pre>
