From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Mon, 02 Feb 2026 13:55:17 +0000
Message-ID: <482629.c3835275211@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3835275211
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482629`
Commit: `684a0427100ce60f95b3280feb26af0faf0044d5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 4 packages built:

- abc-verifier
- acl2-minimal
- librelane
- librelane.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- acl2
- acl2-minimal

  :white_check_mark: 3 packages built:

- abc-verifier
- librelane
- librelane.dist

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- abc-verifier

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 2 packages built:

- abc-verifier
- acl2-minimal

---

Error logs: `x86_64-linux`

acl2
<pre>Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/centaur/vl/mlib/json.cert (32.986s) at 02-Feb-2026 13:03:44.978
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/arith-and-logic.cert (33.155s) at 02-Feb-2026 13:03:46.390
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/centaur/vl/loader/parser/statements.cert (90.100s) at 02-Feb-2026 13:03:46.555
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/move.cert (33.369s) at 02-Feb-2026 13:03:46.615
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/bit.cert (34.673s) at 02-Feb-2026 13:03:47.903
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/centaur/vl/transforms/annotate/shadowcheck.cert (37.854s) at 02-Feb-2026 13:03:49.844
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/rotate-and-shift.cert (36.653s) at 02-Feb-2026 13:03:49.975
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/workshops/2023/kumar-etal/nbrs-topics-state.cert (83.717s) at 02-Feb-2026 13:03:54.799
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/centaur/vl/transforms/annotate/increment-elim.cert (47.584s) at 02-Feb-2026 13:03:54.852
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/vescmul/summation-tree-meta-fncs.cert (51.282s) at 02-Feb-2026 13:03:57.987
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/filesystems/absfat/abs-find-file.cert (373.832s) at 02-Feb-2026 13:03:59.128
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/system/fmt-support.cert (631.866s) at 02-Feb-2026 13:04:13.790
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/centaur/sv/vl/use-set.cert (83.867s) at 02-Feb-2026 13:04:25.469
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/x86isa/machine/instructions/string.cert (92.788s) at 02-Feb-2026 13:04:46.627
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/kestrel/crypto/sha-3/connect-to-keccak-8.cert (144.200s) at 02-Feb-2026 13:04:51.419
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/kestrel/crypto/sha-3/connect-to-keccak-256.cert (173.556s) at 02-Feb-2026 13:05:19.677
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/filesystems/eqfat.cert (435.474s) at 02-Feb-2026 13:07:24.679
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/workshops/2023/vonhippel-etal/rfc6298.cert (423.442s) at 02-Feb-2026 13:07:44.028
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/projects/async/fifo/round-robin1.cert (735.769s) at 02-Feb-2026 13:08:48.623
Built /nix/store/y4abjgc65k034swwp4bis6r5cfrqf7vi-acl2-8.6/share/acl2/books/workshops/2011/krug-et-al/support/MinVisor/setup-nested-page-tables.cert (1056.581s) at 02-Feb-2026 13:13:33.500</pre>

---

Error logs: `aarch64-linux`

acl2
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/qx4vrgwgiainc7kal395jsr8s528q4c9-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

acl2-minimal
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/g7gh6riiygb0gf8nvvfmdgdrfwsafgcm-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

---

Error logs: `aarch64-darwin`

acl2
<pre>   | Time:  10.25 seconds (prove: 0.00, print: 0.00, other: 10.25)
   |
   | ACL2 Error [Failure] in (CERTIFY-BOOK &quot;input-files&quot; ...):  See :DOC
   | failure.
   |
   | ******** FAILED ********
   | ; (EV-REC *RETURN-LAST-ARG3* ...) took
   | ; 10.25 seconds realtime, 3.78 seconds runtime
   | ; (1,797,870,848 bytes allocated).
   | ACL2 !&gt;Bye.
   | Exit code from ACL2 is 0
   | input-files.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/7kzsy1amkgajkcf6vrylwdmq8rz9qimq-acl2-8.6/share/acl2/books/kestrel/c/syntax/tests/input-files.lisp

make: *** [/nix/store/7kzsy1amkgajkcf6vrylwdmq8rz9qimq-acl2-8.6/share/acl2/books/build/make_cert:116: kestrel/c/syntax/tests/input-files.cert] Error 1
make: *** Attente des tâches non terminées....
Built /nix/store/7kzsy1amkgajkcf6vrylwdmq8rz9qimq-acl2-8.6/share/acl2/books/kestrel/c/atc/tests/defobject.cert (11.645s) at 02-Feb-2026 13:47:56.086
Built /nix/store/7kzsy1amkgajkcf6vrylwdmq8rz9qimq-acl2-8.6/share/acl2/books/kestrel/yul/language/lexer.cert (59.842s) at 02-Feb-2026 13:48:15.097
Built /nix/store/7kzsy1amkgajkcf6vrylwdmq8rz9qimq-acl2-8.6/share/acl2/books/demos/ppr1-experiments-thm-1-ppr1.cert (486.063s) at 02-Feb-2026 13:54:03.238</pre>
