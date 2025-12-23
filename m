From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moosefs: 4.58.2 -> 4.58.3
Date: Tue, 23 Dec 2025 10:33:43 +0000
Message-ID: <473270.c3686112642@nixpkgs.nixlore.dev>
In-Reply-To: <473270@nixpkgs.nixlore.dev>
References: <473270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473270#issuecomment-3686112642
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473270`
Commit: [`8d1c6be162e214023476a3955a910d9b540d7582`](https://github.com/NixOS/nixpkgs/commit/8d1c6be162e214023476a3955a910d9b540d7582) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d1c6be162e214023476a3955a910d9b540d7582..pull/473270/head))
Merge: [`78c4f0b30beeae342c8383fe1f57bde332aa58e9`](https://github.com/NixOS/nixpkgs/commit/78c4f0b30beeae342c8383fe1f57bde332aa58e9)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/20457316490

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moosefs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moosefs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- moosefs

---

Error logs: `x86_64-darwin`

moosefs
<pre># TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See mfstests/test-suite.log for debugging.
Some test(s) failed.  Please report this to bugs@moosefs.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:1055: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-8126-4089872376/source/mfstests&#x27;
make[2]: *** [Makefile:1190: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-8126-4089872376/source/mfstests&#x27;
make[1]: *** [Makefile:1290: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-8126-4089872376/source/mfstests&#x27;
make: *** [Makefile:488: check-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- moosefs

---

Error logs: `aarch64-darwin`

moosefs
<pre># TOTAL: 5
# PASS:  3
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See mfstests/test-suite.log for debugging.
Some test(s) failed.  Please report this to bugs@moosefs.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:1055: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-20634-1131517429/source/mfstests&#x27;
make[2]: *** [Makefile:1190: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-20634-1131517429/source/mfstests&#x27;
make[1]: *** [Makefile:1290: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-20634-1131517429/source/mfstests&#x27;
make: *** [Makefile:488: check-recursive] Error 1</pre>
