From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 0.61 -> 0.62
Date: Sun, 08 Feb 2026 22:14:57 +0000
Message-ID: <487359.c3868413710@nixpkgs.nixlore.dev>
In-Reply-To: <487359@nixpkgs.nixlore.dev>
References: <487359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487359#issuecomment-3868413710
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487359`
Commit: `4e570292fb11af3758cdd321b705dff6cd45ef88`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- abc-verifier
- acl2
- librelane
- librelane.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- acl2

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

  :white_check_mark: 1 package built:

- abc-verifier

---

Error logs: `aarch64-linux`

acl2
<pre>  4:            Ignore error and continue loading file &quot;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  5:            Abort loading file &quot;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2/acl2-init.lisp&quot;.
  6:            Retry EVAL of current toplevel form.
  7:            Ignore error and continue loading file &quot;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2/init.lisp&quot;.
  8:            Abort loading file &quot;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2/init.lisp&quot;.
  9:            Exit debugger, returning to top level.

(SB-INT:SIMPLE-EVAL-IN-LEXENV (ERROR &quot;This Lisp is unsuitable for ACL2, because it failed ~%a check that ~
          floating-point overflow causes an error.&quot;) #&lt;NULL-LEXENV&gt;)
0]
T
* make[3]: Entering directory &#x27;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2&#x27;
Compile FAILED: file acl2-status.txt is missing.
make[3]: *** [GNUmakefile:410: check_compile_ok] Error 1
make[3]: Leaving directory &#x27;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2&#x27;
make[2]: *** [GNUmakefile:471: compile] Error 2
make[2]: Leaving directory &#x27;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2&#x27;
make[1]: *** [GNUmakefile:457: full] Error 2
make[1]: Leaving directory &#x27;/nix/store/yg5l1dblwyhkk5sfpmiwggm3cddb4x02-acl2-8.6/share/acl2&#x27;
make: *** [GNUmakefile:727: large] Error 2</pre>

---

Error logs: `aarch64-darwin`

acl2
<pre>   | Form:  (CERTIFY-BOOK &quot;ipasir-tests&quot; ...)
   | Rules: NIL
   | Warnings:  Ttags
   | Time:  1.00 seconds (prove: 0.00, print: 0.00, other: 1.00)
   |
   | ACL2 Error [Failure] in (CERTIFY-BOOK &quot;ipasir-tests&quot; ...):  See :DOC
   | failure.
   |
   | ******** FAILED ********
   | ACL2 !&gt;Bye.
   | #P&quot;/nix/store/fpy99nmwkj55dpr8x5wdanhmyvk6fna7-acl2-8.6/share/acl2/books/centaur/ipasir/load-ipasir-sharedlib-raw.lsp&quot;:Exit code from ACL2 is 0
   | ipasir-tests.cert seems to be missing

**CERTIFICATION FAILED** for /nix/store/fpy99nmwkj55dpr8x5wdanhmyvk6fna7-acl2-8.6/share/acl2/books/centaur/ipasir/ipasir-tests.lisp

make: *** [/nix/store/fpy99nmwkj55dpr8x5wdanhmyvk6fna7-acl2-8.6/share/acl2/books/build/make_cert:116: centaur/ipasir/ipasir-tests.cert] Error 1
make: *** Attente des tâches non terminées....
Built /nix/store/fpy99nmwkj55dpr8x5wdanhmyvk6fna7-acl2-8.6/share/acl2/books/centaur/lispfloat/top.cert (0.448s) at 08-Feb-2026 01:04:26.115
Built /nix/store/fpy99nmwkj55dpr8x5wdanhmyvk6fna7-acl2-8.6/share/acl2/books/centaur/sv/svex/context-alist.cert (1.537s) at 08-Feb-2026 01:04:26.122
Built /nix/store/fpy99nmwkj55dpr8x5wdanhmyvk6fna7-acl2-8.6/share/acl2/books/centaur/bitops/sparseint.cert (23.444s) at 08-Feb-2026 01:04:28.562</pre>
