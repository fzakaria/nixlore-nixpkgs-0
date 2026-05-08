From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for < 9.10 on darwin
Date: Fri, 08 May 2026 14:17:42 +0000
Message-ID: <517899.c4407116029@nixpkgs.nixlore.dev>
In-Reply-To: <517899@nixpkgs.nixlore.dev>
References: <517899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517899#issuecomment-4407116029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517899`
Commit: `5d9e9afb541098d4507a58edeeb8ad34ecaf5b3a`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- elmPackages.elm-format
- haskell.compiler.ghc98 (haskell.compiler.ghc984)
- haskell.compiler.ghc98.doc (haskell.compiler.ghc984.doc)
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server

  :white_check_mark: 18 packages built:

- elm-land
- elmPackages.elm
- elmPackages.elm-analyse
- elmPackages.elm-doc-preview
- elmPackages.elm-graphql
- elmPackages.elm-verify-examples
- elmPackages.elm-xref
- elmPackages.elm.doc
- haskell.compiler.ghc94 (haskell.compiler.ghc948)
- haskell.compiler.ghc94.doc (haskell.compiler.ghc948.doc)
- haskell.compiler.ghc96 (haskell.compiler.ghc967)
- haskell.compiler.ghc96.doc (haskell.compiler.ghc967.doc)
- haskell.compiler.native-bignum.ghc94 (haskell.compiler.native-bignum.ghc948)
- haskell.compiler.native-bignum.ghc94.doc (haskell.compiler.native-bignum.ghc948.doc)
- haskell.compiler.native-bignum.ghc96 (haskell.compiler.native-bignum.ghc967)
- haskell.compiler.native-bignum.ghc96.doc (haskell.compiler.native-bignum.ghc967.doc)
- haskell.compiler.native-bignum.ghc98 (haskell.compiler.native-bignum.ghc984)
- haskell.compiler.native-bignum.ghc98.doc (haskell.compiler.native-bignum.ghc984.doc)

---

Error logs: `aarch64-darwin`

haskell.compiler.ghc98
<pre>| Run Cc (FindCDependencies CDep) Stage1: libraries/ghc-prim/cbits/longlong.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/longlong.o.d
| Run Ghc CompileCWithGhc Stage1: libraries/ghc-prim/cbits/longlong.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/longlong.o
| Run Cc (FindCDependencies CDep) Stage1: libraries/ghc-prim/cbits/pext.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/pext.o.d
0;Running for 24m29s [21218/30927], predicted 7m23s (76%)| Run Cc (FindCDependencies CDep) Stage1: libraries/ghc-prim/cbits/bitrev.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/bitrev.o.d
| Run Ghc CompileCWithGhc Stage1: libraries/ghc-prim/cbits/bitrev.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/bitrev.o
| Run Cc (FindCDependencies CDep) Stage1: libraries/ghc-prim/cbits/mulIntMayOflo.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/mulIntMayOflo.o.d
| Run Ghc CompileCWithGhc Stage1: libraries/ghc-prim/cbits/mulIntMayOflo.c =&gt; _build/stage1/libraries/ghc-prim/build/c/cbits/mulIntMayOflo.o
| Run Ghc CompileHs Stage1: compiler/GHC/Tc/Types/LclEnv.hs-boot =&gt; _build/stage1/compiler/build/GHC/Tc/Types/LclEnv.p_o-boot
Command line: _build/stage0/bin/ghc -Wall -Wcompat -hisuf p_hi -osuf p_o -hcsuf p_hc -static -prof -hide-all-packages -no-user-package-db &#x27;-package-env -&#x27; &#x27;-package-db _build/stage1/inplace/package.conf.d&#x27; &#x27;-this-unit-id ghc-9.8.4-3d23&#x27; &#x27;-package-id array-0.5.8.0-4f8d&#x27; &#x27;-package-id base-4.19.2.0-305d&#x27; &#x27;-package-id binary-0.8.9.1-91a3&#x27; &#x27;-package-id bytestring-0.12.1.0-ea4e&#x27; &#x27;-package-id containers-0.6.8-c68c&#x27; &#x27;-package-id deepseq-1.5.1.0-50a4&#x27; &#x27;-package-id directory-1.3.8.5-600b&#x27; &#x27;-package-id exceptions-0.10.7-790e&#x27; &#x27;-package-id filepath-1.4.301.0-72da&#x27; &#x27;-package-id ghc-boot-9.8.4-1f50&#x27; &#x27;-package-id ghc-heap-9.8.4-52ae&#x27; &#x27;-package-id ghci-9.8.4-764e&#x27; &#x27;-package-id hpc-0.7.0.0-2b65&#x27; &#x27;-package-id process-1.6.25.0-f423&#x27; &#x27;-package-id semaphore-compat-1.0.0-f2af&#x27; &#x27;-package-id stm-2.5.3.1-6c22&#x27; &#x27;-package-id template-haskell-2.21.0.0-9233&#x27; &#x27;-package-id time-1.12.2-cdd2&#x27; &#x27;-package-id transformers-0.6.1.0-1dae&#x27; &#x27;-package-id unix-2.8.6.0-d9ca&#x27; -i -i/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/compiler/build -i/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/compiler/build/autogen -i/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/compiler -Irts/include -I_build/stage1/compiler/build -I_build/stage1/compiler/build/. -Icompiler/. -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/process/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/process/build/include -I/nix/store/89chwnfifq090qsnq6fmy8pcqypbpry8-libffi-40-dev/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/directory -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/directory/build -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/unix/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/unix/build/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/time/lib/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/time/build/lib/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/containers/containers/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/containers/containers/build/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/bytestring/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/bytestring/build/include -I/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/base/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/base/build/include -I/nix/store/sa8ysd2xx63fbkj3gcx8yx8jfqdm6m58-gmp-with-cxx-6.3.0-dev/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/libraries/ghc-bignum/include/ -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/libraries/ghc-bignum/build/include/ -I/nix/store/89chwnfifq090qsnq6fmy8pcqypbpry8-libffi-40-dev/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/rts/include -I/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/rts/build/include -optP-include -optP_build/stage1/compiler/build/autogen/cabal_macros.h -optc--target=arm64-apple-darwin -optc-Qunused-arguments -optP-DHAVE_INTERNAL_INTERPRETER -optP-DCAN_LOAD_DLL -outputdir _build/stage1/compiler/build -fdiagnostics-color=always -Wall -Wno-name-shadowing -Wnoncanonical-monad-instances -Wnoncanonical-monoid-instances -XHaskell2010 -XNoImplicitPrelude -XBangPatterns -XScopedTypeVariables -XMonoLocalBinds -XTypeOperators -no-global-package-db -package-db=/nix/var/nix/builds/nix-27209-1595976424/ghc-9.8.4-source/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-unknown-pragmas -optP-Wno-nonportable-include-path -c compiler/GHC/Tc/Types/LclEnv.hs-boot -o _build/stage1/compiler/build/GHC/Tc/Types/LclEnv.p_o-boot -O -H64m -O2 -haddock -haddock -Winvalid-haddock -Wno-deprecated-flags -Wcpp-undef
===&gt; Command failed with error code: 1

compiler/GHC/Tc/Types/LclEnv.hs-boot:1:1: error: [GHC-88719]
    Failed to load interface for ‘GHC.Types’.
    Perhaps you haven&#x27;t installed the profiling libraries for package ‘ghc-prim-0.11.0’?
    Use -v to see a list of the files searched for.
  |
1 | module GHC.Tc.Types.LclEnv where
  | ^
0;Finished in 24m55sCommand failed
Build failed.</pre>

---

Looks like that's already an improvement, but I'm still getting a build failure for `haskell.compiler.ghc98`.
