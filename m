From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.compiler.ghc{96,98,=E2=80=A6}:_drop_obs?= =?utf-8?q?olete_workaround_on_darwin?=
Date: Sun, 17 May 2026 12:29:25 +0000
Message-ID: <520191.c4470644793@nixpkgs.nixlore.dev>
In-Reply-To: <520191@nixpkgs.nixlore.dev>
References: <520191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520191#issuecomment-4470644793
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520191 --package haskell.compiler.ghc98 --package haskell.compiler.ghcHEAD --package haskell.compiler.ghc96 --package haskell.compiler.ghc914 --package haskell.compiler.ghc912`
Commit: `9adad4824385d94a8b78f20b8195017018a6b6ac`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- haskell.compiler.ghc98
- haskell.compiler.ghc98.doc (haskell.compiler.ghc98.doc.doc)

  :white_check_mark: 8 packages built:

- haskell.compiler.ghc912
- haskell.compiler.ghc912.doc (haskell.compiler.ghc912.doc.doc)
- haskell.compiler.ghc914
- haskell.compiler.ghc914.doc (haskell.compiler.ghc914.doc.doc)
- haskell.compiler.ghc96
- haskell.compiler.ghc96.doc (haskell.compiler.ghc96.doc.doc)
- haskell.compiler.ghcHEAD
- haskell.compiler.ghcHEAD.doc (haskell.compiler.ghcHEAD.doc.doc)

---

Error logs: `aarch64-darwin`

haskell.compiler.ghc98
<pre>0;Running for 29m20s [22884/33929], predicted 10m47s (73%)| Run Ghc CompileCWithGhc Stage1: utils/hp2ps/Curves.c =&gt; _build/stage1/utils/hp2ps/build/c/Curves.dyn_o
| Run Ghc LinkHs Stage1: _build/stage1/utils/hp2ps/build/c/AreaBelow.dyn_o (and 17 more) =&gt; _build/stage1/bin/hp2ps
/---------------------------------------------------------\
| Successfully built program &#x27;hp2ps&#x27; (Stage1).            |
| Executable: _build/stage1/bin/hp2ps                     |
| Program synopsis: Heap Profile to PostScript converter. |
\---------------------------------------------------------/
| Run Ghc FindHsDependencies Stage1: libraries/ghc-prim/GHC/CString.hs (and 12 more) =&gt; _build/stage1/libraries/ghc-prim/.dependencies.mk
| Remove file _build/stage1/libraries/ghc-prim/.dependencies.mk.bak
| Run Ghc CompileHs Stage1: libraries/ghc-prim/GHC/Types.hs =&gt; _build/stage1/libraries/ghc-prim/build/GHC/Types.p_o
0;Running for 29m25s [22919/33935], predicted 10m41s (73%)| Remove file _build/stage1/compiler/.dependencies.mk.bak
| Run Ghc CompileHs Stage1: compiler/GHC/Utils/Containers/Internal/StrictPair.hs =&gt; _build/stage1/compiler/build/GHC/Utils/Containers/Internal/StrictPair.o
Command line: _build/stage0/bin/ghc -Wall -Wcompat -dynamic-too -hisuf hi -osuf o -hcsuf hc -static -hide-all-packages -no-user-package-db &#x27;-package-env -&#x27; &#x27;-package-db _build/stage1/inplace/package.conf.d&#x27; &#x27;-this-unit-id ghc-9.8.4-b2d8&#x27; &#x27;-package-id array-0.5.8.0-05a2&#x27; &#x27;-package-id base-4.19.2.0-b71d&#x27; &#x27;-package-id binary-0.8.9.1-5448&#x27; &#x27;-package-id bytestring-0.12.1.0-48c5&#x27; &#x27;-package-id containers-0.6.8-69fe&#x27; &#x27;-package-id deepseq-1.5.1.0-c26b&#x27; &#x27;-package-id directory-1.3.8.5-fb28&#x27; &#x27;-package-id exceptions-0.10.7-1c83&#x27; &#x27;-package-id filepath-1.4.301.0-2c10&#x27; &#x27;-package-id ghc-boot-9.8.4-05a6&#x27; &#x27;-package-id ghc-heap-9.8.4-4a52&#x27; &#x27;-package-id ghci-9.8.4-4a4b&#x27; &#x27;-package-id hpc-0.7.0.0-288e&#x27; &#x27;-package-id process-1.6.25.0-414d&#x27; &#x27;-package-id semaphore-compat-1.0.0-25f5&#x27; &#x27;-package-id stm-2.5.3.1-3c81&#x27; &#x27;-package-id template-haskell-2.21.0.0-f07b&#x27; &#x27;-package-id time-1.12.2-7e54&#x27; &#x27;-package-id transformers-0.6.1.0-97bd&#x27; &#x27;-package-id unix-2.8.6.0-2dd3&#x27; -i -i/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/compiler/build -i/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/compiler/build/autogen -i/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/compiler -Irts/include -I_build/stage1/compiler/build -I_build/stage1/compiler/build/. -Icompiler/. -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/process/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/process/build/include -I/nix/store/w7dzmiqzvyi34aw6xxpa4jbwpgni41h7-libffi-40-dev/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/directory -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/directory/build -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/unix/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/unix/build/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/time/lib/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/time/build/lib/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/containers/containers/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/containers/containers/build/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/bytestring/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/bytestring/build/include -I/nix/store/wjb6smwmv8cynnr776j01kjjzdks1863-libiconv-113/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/base/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/base/build/include -I/nix/store/j5djc8kipzj2ycdm9lmad61ngbxccb1j-gmp-with-cxx-6.3.0-dev/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/libraries/ghc-bignum/include/ -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/libraries/ghc-bignum/build/include/ -I/nix/store/w7dzmiqzvyi34aw6xxpa4jbwpgni41h7-libffi-40-dev/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/rts/include -I/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/rts/build/include -optP-include -optP_build/stage1/compiler/build/autogen/cabal_macros.h -optc--target=arm64-apple-darwin -optc-Qunused-arguments -optP-DHAVE_INTERNAL_INTERPRETER -optP-DCAN_LOAD_DLL -outputdir _build/stage1/compiler/build -fdiagnostics-color=always -Wall -Wno-name-shadowing -Wnoncanonical-monad-instances -Wnoncanonical-monoid-instances -XHaskell2010 -XNoImplicitPrelude -XBangPatterns -XScopedTypeVariables -XMonoLocalBinds -XTypeOperators -no-global-package-db -package-db=/nix/var/nix/builds/nix-68492-384822011/ghc-9.8.4-source/_build/stage1/inplace/package.conf.d -ghcversion-file=rts/include/ghcversion.h -ghcversion-file=rts/include/ghcversion.h -Wnoncanonical-monad-instances -optc-Wno-unknown-pragmas -optP-Wno-nonportable-include-path -c compiler/GHC/Utils/Containers/Internal/StrictPair.hs -o _build/stage1/compiler/build/GHC/Utils/Containers/Internal/StrictPair.o -O -H64m -O2 -haddock -haddock -Winvalid-haddock -Wno-deprecated-flags -Wcpp-undef
===&gt; Command failed with error code: 1
Failed to load interface for ‘GHC.Tuple.Prim’.
There are files missing in the ‘ghc-prim-0.11.0’ package,
try running &#x27;ghc-pkg check&#x27;.
Use -v to see a list of the files searched for.
0;Finished in 29m28sCommand failed
Build failed.</pre>
