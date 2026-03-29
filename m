From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fflas-ffpack: detect OpenMP
Date: Sun, 29 Mar 2026 21:50:53 +0000
Message-ID: <504738.c4151158768@nixpkgs.nixlore.dev>
In-Reply-To: <504738@nixpkgs.nixlore.dev>
References: <504738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504738#issuecomment-4151158768
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504738`
Commit: [`93d5e2a3175d9dafa60d54d5bb31d91ac2d032e4`](https://github.com/NixOS/nixpkgs/commit/93d5e2a3175d9dafa60d54d5bb31d91ac2d032e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93d5e2a3175d9dafa60d54d5bb31d91ac2d032e4..pull/504738/head))
Merge: [`cad431ec32aa8562755f7bd7367991a5ace2f37c`](https://github.com/NixOS/nixpkgs/commit/cad431ec32aa8562755f7bd7367991a5ace2f37c)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/23716841583

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 2 packages built:

- fflas-ffpack
- linbox

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linbox
- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- fflas-ffpack

---

Error logs: `aarch64-linux`

linbox
<pre># SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to linbox-use@googlegroups.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:2727: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/build/source/tests&#x27;
make[3]: *** [Makefile:2862: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/build/source/tests&#x27;
make[2]: *** [Makefile:3253: check-am] Error 2
make[2]: Leaving directory &#x27;/build/source/tests&#x27;
make[1]: *** [Makefile:2620: check-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source/tests&#x27;
make: *** [Makefile:597: check-recursive] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fflas-ffpack
- linbox

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- linbox
- sage
- sageWithDoc

  :white_check_mark: 1 package built:

- fflas-ffpack

---

Error logs: `aarch64-darwin`

linbox
<pre># SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to linbox-use@googlegroups.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:2727: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-96187-849119671/source/tests&#x27;
make[3]: *** [Makefile:2862: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-96187-849119671/source/tests&#x27;
make[2]: *** [Makefile:3253: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-96187-849119671/source/tests&#x27;
make[1]: *** [Makefile:2620: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-96187-849119671/source/tests&#x27;
make: *** [Makefile:597: check-recursive] Error 1</pre>
