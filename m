From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpsolve: modernize
Date: Tue, 12 May 2026 04:14:26 +0000
Message-ID: <519219.c4427270915@nixpkgs.nixlore.dev>
In-Reply-To: <519219@nixpkgs.nixlore.dev>
References: <519219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519219#issuecomment-4427270915
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519219`
Commit: [`a22e782649fc21dcea1d055c616d9f25d555719f`](https://github.com/NixOS/nixpkgs/commit/a22e782649fc21dcea1d055c616d9f25d555719f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a22e782649fc21dcea1d055c616d9f25d555719f..pull/519219/head))
Merge: [`a14808ae73e79657a69c6264e2d0d057e8664656`](https://github.com/NixOS/nixpkgs/commit/a14808ae73e79657a69c6264e2d0d057e8664656)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/25712617624

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mpsolve
- mpsolve.dev
- mpsolve.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mpsolve
- mpsolve.dev
- mpsolve.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- mpsolve
- mpsolve.dev
- mpsolve.man

---

Error logs: `x86_64-darwin`

mpsolve
<pre># FAIL:  3
# XPASS: 0
# ERROR: 0
============================================================================
See examples/python/tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to leonardo@robol.it,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[5]: *** [Makefile:606: test-suite.log] Error 1
make[5]: Leaving directory &#x27;/nix/build/nix-5368-2621995729/source/examples/python/tests&#x27;
make[4]: *** [Makefile:741: check-TESTS] Error 2
make[4]: Leaving directory &#x27;/nix/build/nix-5368-2621995729/source/examples/python/tests&#x27;
make[3]: *** [Makefile:827: check-am] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-5368-2621995729/source/examples/python/tests&#x27;
make[2]: *** [Makefile:507: check-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-5368-2621995729/source/examples/python&#x27;
make[1]: *** [Makefile:440: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5368-2621995729/source/examples&#x27;
make: *** [Makefile:499: check-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- mpsolve
- mpsolve.dev
- mpsolve.man

---

Error logs: `aarch64-darwin`

mpsolve
<pre># FAIL:  3
# XPASS: 0
# ERROR: 0
============================================================================
See examples/python/tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to leonardo@robol.it,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[5]: *** [Makefile:606: test-suite.log] Error 1
make[5]: Leaving directory &#x27;/nix/build/nix-24552-2148917400/source/examples/python/tests&#x27;
make[4]: *** [Makefile:741: check-TESTS] Error 2
make[4]: Leaving directory &#x27;/nix/build/nix-24552-2148917400/source/examples/python/tests&#x27;
make[3]: *** [Makefile:827: check-am] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-24552-2148917400/source/examples/python/tests&#x27;
make[2]: *** [Makefile:507: check-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-24552-2148917400/source/examples/python&#x27;
make[1]: *** [Makefile:440: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-24552-2148917400/source/examples&#x27;
make: *** [Makefile:499: check-recursive] Error 1</pre>
