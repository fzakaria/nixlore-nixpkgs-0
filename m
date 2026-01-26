From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Mon, 26 Jan 2026 03:23:42 +0000
Message-ID: <482629.c3797748730@nixpkgs.nixlore.dev>
In-Reply-To: <482629@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#issuecomment-3797748730
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482629`
Commit: [`472f8a8ddabc72c383106a15fb8af5a22987a182`](https://github.com/NixOS/nixpkgs/commit/472f8a8ddabc72c383106a15fb8af5a22987a182) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/472f8a8ddabc72c383106a15fb8af5a22987a182..pull/482629/head))
Merge: [`efdd508736dde39dd9f9da127052f973cbb9b9a0`](https://github.com/NixOS/nixpkgs/commit/efdd508736dde39dd9f9da127052f973cbb9b9a0)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21342043305

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- acl2
- librelane
- librelane.dist

  :white_check_mark: 1 package built:

- abc-verifier

---

Error logs: `x86_64-linux`

acl2
<pre>   | Time:  13.75 seconds (prove: 0.00, print: 0.00, other: 13.74)
   |
   | ACL2 Error [Failure] in (CERTIFY-BOOK &quot;input-files&quot; ...):  See :DOC
   | failure.
   |
   | ******** FAILED ********
   | ; (EV-REC *RETURN-LAST-ARG3* ...) took
   | ; 13.75 seconds realtime, 13.43 seconds runtime
   | ; (1,798,545,136 bytes allocated).
   | ACL2 !&gt;Bye.
   | Exit code from ACL2 is 0
   | input-files.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/c/syntax/tests/input-files.lisp

make: *** [/nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/build/make_cert:116: kestrel/c/syntax/tests/input-files.cert] Error 1
make: *** Waiting for unfinished jobs....
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/c/syntax/tests/parser.cert (11.027s) at 26-Jan-2026 03:20:43.340
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/kestrel/yul/language/lexer.cert (148.968s) at 26-Jan-2026 03:21:38.481
Built /nix/store/cw4zvxnxfh1ci70slldb409yk5dixcwd-acl2-8.6/share/acl2/books/demos/ppr1-experiments.cert (539.447s) at 26-Jan-2026 03:23:11.224</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- acl2
- librelane
- librelane.dist

  :white_check_mark: 1 package built:

- abc-verifier

---

Error logs: `aarch64-linux`

acl2
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/r9z2fpabxsidyvcfl0f187y83d5wyhw9-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 1 package built:

- abc-verifier

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- acl2

  :white_check_mark: 1 package built:

- abc-verifier
