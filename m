From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] uutils-coreutils: 0.0.30 -> 0.2.2; add matthiasbeyer as maintainer
Date: Sat, 13 Sep 2025 21:58:57 +0000
Message-ID: <442707.c3288885622@nixpkgs.nixlore.dev>
In-Reply-To: <442707@nixpkgs.nixlore.dev>
References: <442707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442707#issuecomment-3288885622
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442707`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17701088136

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
<pre>thread &#x27;tests::echo::echo_string&#x27; panicked at /nix/build/nix-build-gleam-1.11.1.drv-22975-3743920269/gleam-1.11.1-vendor/insta-1.41.1/src/runtime.rs:721:13:
snapshot assertion for &#x27;echo_string&#x27; failed in line 181. Result does not match previous snapshot in allow-duplicates block.

failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_string
    tests::echo::echo_tuple

test result: FAILED. 1 passed; 11 failed; 0 ignored; 0 measured; 1 filtered out; finished in 12.26s

error: test failed, to rerun pass `-p test-output --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- elmPackages.elm-coverage
- elmPackages.elm-instrument
- elmPackages.elm-verify-examples
- elmPackages.elmi-to-json
- haskell.compiler.ghc810 (haskell.compiler.ghc8107)
- haskell.compiler.ghc810.doc (haskell.compiler.ghc8107.doc)
- haskell.compiler.ghc90 (haskell.compiler.ghc902)
- haskell.compiler.ghc90.doc (haskell.compiler.ghc902.doc)
- haskell.compiler.ghc92 (haskell.compiler.ghc928)
- haskell.compiler.ghc92.doc (haskell.compiler.ghc928.doc)
- haskell.compiler.integer-simple.ghc810 (haskell.compiler.integer-simple.ghc8107)
- haskell.compiler.integer-simple.ghc810.doc (haskell.compiler.integer-simple.ghc8107.doc)
- haskell.compiler.native-bignum.ghc90 (haskell.compiler.native-bignum.ghc902)
- haskell.compiler.native-bignum.ghc90.doc (haskell.compiler.native-bignum.ghc902.doc)
- haskell.compiler.native-bignum.ghc92 (haskell.compiler.native-bignum.ghc928)
- haskell.compiler.native-bignum.ghc92.doc (haskell.compiler.native-bignum.ghc928.doc)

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

/nix/build/nix-build-ghc-9.0.2.drv-28680-6253143/ghc98486_0/ghc_1.s:12:2: error:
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

haskell.compiler.ghc92
<pre>
includes/stg/SMP.h:499:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      499 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
          |                                      ^
          |                                       void
    |
499 | EXTERN_INLINE void store_load_barrier() {} /* nothing */
    |                                      ^

includes/stg/SMP.h:500:38: error:
     warning: a function declaration without a prototype is deprecated in all versions of C [-Wstrict-prototypes]
      500 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
          |                                      ^
          |                                       void
    |
500 | EXTERN_INLINE void load_load_barrier () {} /* nothing */
    |                                      ^
3 warnings generated.
make: *** [Makefile:128: all] Error 2</pre>

haskell.compiler.integer-simple.ghc810
<pre>54 | _StgReturn:
   | ^
_StgReturn:
^

/nix/build/nix-build-ghc-integer-simple-8.10.7.drv-28680-6253145/ghc42363_0/ghc_1.s:12:2: error:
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

haskell.compiler.native-bignum.ghc90
<pre>54 | _StgReturn:
   | ^
_StgReturn:
^

/nix/build/nix-build-ghc-native-bignum-9.0.2.drv-28680-6253146/ghc43786_0/ghc_1.s:12:2: error:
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
