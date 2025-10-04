From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moosefs: 4.58.0 -> 4.58.1
Date: Sat, 04 Oct 2025 19:22:04 +0000
Message-ID: <448318.c3368489829@nixpkgs.nixlore.dev>
In-Reply-To: <448318@nixpkgs.nixlore.dev>
References: <448318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448318#issuecomment-3368489829
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448318`
Commit: [`7584d98b694582ad8605ec38a16d74466c6a2fae`](https://github.com/NixOS/nixpkgs/commit/7584d98b694582ad8605ec38a16d74466c6a2fae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7584d98b694582ad8605ec38a16d74466c6a2fae..pull/448318/head))
Merge: [`657d07b39d5390b17533284b10f21c035aa893e3`](https://github.com/NixOS/nixpkgs/commit/657d07b39d5390b17533284b10f21c035aa893e3)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18246308806

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moosefs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moosefs

---
### `x86_64-darwin` (sandbox = true)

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
make[3]: *** [Makefile:1047: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-8562-3776689279/source/mfstests&#x27;
make[2]: *** [Makefile:1182: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-8562-3776689279/source/mfstests&#x27;
make[1]: *** [Makefile:1282: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-8562-3776689279/source/mfstests&#x27;
make: *** [Makefile:480: check-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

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
make[3]: *** [Makefile:1047: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-89566-2452727082/source/mfstests&#x27;
make[2]: *** [Makefile:1182: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-89566-2452727082/source/mfstests&#x27;
make[1]: *** [Makefile:1282: check-am] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-89566-2452727082/source/mfstests&#x27;
make: *** [Makefile:480: check-recursive] Error 1</pre>
