From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rakudo: 2025.06.1 -> 2025.08
Date: Fri, 29 Aug 2025 04:51:44 +0000
Message-ID: <438120.c3235717415@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120#issuecomment-3235717415
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438120`
Commit: [`27a1ac22ff6abe625491c375f3ff034f05a5f502`](https://github.com/NixOS/nixpkgs/commit/27a1ac22ff6abe625491c375f3ff034f05a5f502) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27a1ac22ff6abe625491c375f3ff034f05a5f502..pull/438120/head))
Merge: [`6b5fc1052ec2158392f450ee2d8c7b2769c44687`](https://github.com/NixOS/nixpkgs/commit/6b5fc1052ec2158392f450ee2d8c7b2769c44687)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17314658395

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- moarvm
- nqp
- rakudo
- zef

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- rakudo
- zef

  :white_check_mark: 2 packages built:

- moarvm
- nqp

---

Error logs: `aarch64-linux`

rakudo
<pre>===(    2580;67  52/59   31/106 )=======================================

t/12-rakuast/var.rakutest ....................................... ok
t/12-rakuast/xx-fixed-in-rakuast.rakutest .......................
t/12-rakuast/xx-fixed-in-rakuast.rakutest ....................... 32/106
t/12-rakuast/xx-fixed-in-rakuast.rakutest ....................... 59/106

t/12-rakuast/xx-fixed-in-rakuast.rakutest ....................... ok

Test Summary Report
-------------------
t/12-rakuast/call-name.rakutest                               (Wstat: 139 (Signal: SEGV, dumped core) Tests: 0 Failed: 0)
  Non-zero wait status: 139
  Parse errors: Bad plan.  You planned 8 tests but ran 0.
t/12-rakuast/xx-fixed-in-rakuast.rakutest                     (Wstat: 0 Tests: 106 Failed: 0)
  TODO passed:   106
Files=163, Tests=2662, 68 wallclock secs ( 0.94 usr  0.34 sys + 244.88 cusr 14.43 csys = 260.59 CPU)
Result: FAIL
make: *** [Makefile:1201: m-coretest5] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- rakudo
- zef

  :white_check_mark: 2 packages built:

- moarvm
- nqp

---

Error logs: `x86_64-darwin`

rakudo
<pre>  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 3 tests but ran 0.
t/05-messages/10-warnings.t                                   (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 9 tests but ran 1.
t/05-messages/02-errors.t                                     (Wstat: 65280 (exited 255) Tests: 6 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 47 tests but ran 6.
t/05-messages/01-errors.t                                     (Wstat: 65280 (exited 255) Tests: 10 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 51 tests but ran 10.
t/12-rakuast/origins.rakutest                                 (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 2 tests but ran 1.
t/12-rakuast/xx-fixed-in-rakuast.rakutest                     (Wstat: 65280 (exited 255) Tests: 31 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 106 tests but ran 31.
Files=163, Tests=2434, 218 wallclock secs ( 2.27 usr  1.07 sys + 472.28 cusr 37.56 csys = 513.18 CPU)
Result: FAIL
make: *** [Makefile:1201: m-coretest5] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- rakudo
- zef

  :white_check_mark: 2 packages built:

- moarvm
- nqp

---

Error logs: `aarch64-darwin`

rakudo
<pre>  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 3 tests but ran 0.
t/05-messages/10-warnings.t                                   (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 9 tests but ran 1.
t/05-messages/01-errors.t                                     (Wstat: 65280 (exited 255) Tests: 10 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 51 tests but ran 10.
t/05-messages/02-errors.t                                     (Wstat: 65280 (exited 255) Tests: 6 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 47 tests but ran 6.
t/12-rakuast/origins.rakutest                                 (Wstat: 65280 (exited 255) Tests: 1 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 2 tests but ran 1.
t/12-rakuast/xx-fixed-in-rakuast.rakutest                     (Wstat: 65280 (exited 255) Tests: 31 Failed: 0)
  Non-zero exit status: 255
  Parse errors: Bad plan.  You planned 106 tests but ran 31.
Files=163, Tests=2434, 90 wallclock secs ( 0.75 usr  0.25 sys + 195.86 cusr 13.35 csys = 210.21 CPU)
Result: FAIL
make: *** [Makefile:1201: m-coretest5] Error 1</pre>
