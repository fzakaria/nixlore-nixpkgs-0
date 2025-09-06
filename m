From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.1.0 -> 0.2.0
Date: Sat, 06 Sep 2025 18:02:27 +0000
Message-ID: <440679.c3262840370@nixpkgs.nixlore.dev>
In-Reply-To: <440679@nixpkgs.nixlore.dev>
References: <440679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440679#issuecomment-3262840370
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440679`
Commit: [`6fda2706ff416aca9ec03411daf0a281dbb84dc4`](https://github.com/NixOS/nixpkgs/commit/6fda2706ff416aca9ec03411daf0a281dbb84dc4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fda2706ff416aca9ec03411daf0a281dbb84dc4..pull/440679/head))
Merge: [`0321025fe39709b2f9ab69f325874a2bcef0c840`](https://github.com/NixOS/nixpkgs/commit/0321025fe39709b2f9ab69f325874a2bcef0c840)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17516259447

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 6 packages built:

- helix-gpt
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---

Error logs: `x86_64-darwin`

gleam
<pre>failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_charlist
    tests::echo::echo_circular_reference
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_singleton
    tests::echo::echo_string
    tests::echo::echo_tuple
    tests::echo::echo_with_message

test result: FAILED. 1 passed; 15 failed; 0 ignored; 0 measured; 1 filtered out; finished in 17.69s

error: test failed, to rerun pass `-p test-output --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- haskell.compiler.ghc810 (haskell.compiler.ghc8107)
- haskell.compiler.ghc810.doc (haskell.compiler.ghc8107.doc)
- haskell.compiler.ghc90 (haskell.compiler.ghc902)
- haskell.compiler.ghc90.doc (haskell.compiler.ghc902.doc)
- haskell.compiler.integer-simple.ghc810 (haskell.compiler.integer-simple.ghc8107)
- haskell.compiler.integer-simple.ghc810.doc (haskell.compiler.integer-simple.ghc8107.doc)
- haskell.compiler.native-bignum.ghc90 (haskell.compiler.native-bignum.ghc902)
- haskell.compiler.native-bignum.ghc90.doc (haskell.compiler.native-bignum.ghc902.doc)

  :white_check_mark: 9 packages built:

- bun
- gleam
- haskell.compiler.ghc8107Binary
- helix-gpt
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---

Error logs: `aarch64-darwin`

haskell.compiler.ghc810
<pre>
includes/stg/SMP.h:472:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      472 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
          |                                      ^
          |                                       void
    |
472 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
    |                                      ^

includes/stg/SMP.h:473:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      473 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
          |                                      ^
          |                                       void
    |
473 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
    |                                      ^
3 warnings generated.
make: *** [Makefile:128: all] Error 2</pre>

haskell.compiler.ghc90
<pre>54 | _StgReturn:
   | ^
_StgReturn:
^

/nix/build/nix-build-ghc-9.0.2.drv-6809-96268797/ghc87008_0/ghc_1.s:12:2: error:
     error: previous .cfi_startproc was here
            .cfi_startproc
            ^
   |
12 |         .cfi_startproc
   |  ^

&lt;no location info&gt;: error:
    Error running clang! you need clang installed to use the LLVM backend
    (or GHC tried to execute clang incorrectly)
`clang&#x27; failed in phase `Clang (Assembler)&#x27;. (Exit code: 1)
make[1]: *** [rts/ghc.mk:345: rts/dist/build/StgCRun.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:128: all] Error 2</pre>

haskell.compiler.integer-simple.ghc810
<pre>54 | _StgReturn:
   | ^
_StgReturn:
^

/nix/build/nix-build-ghc-integer-simple-8.10.7.drv-6809-96268798/ghc48226_0/ghc_1.s:12:2: error:
     error: previous .cfi_startproc was here
            .cfi_startproc
            ^
   |
12 |         .cfi_startproc
   |  ^

&lt;no location info&gt;: error:
    Error running clang! you need clang installed to use the LLVM backend
    (or GHC tried to execute clang incorrectly)
`clang&#x27; failed in phase `Clang (Assembler)&#x27;. (Exit code: 1)
make[1]: *** [rts/ghc.mk:325: rts/dist/build/StgCRun.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:128: all] Error 2</pre>
