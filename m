From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.9.0 -> 5.9.1
Date: Sat, 11 Apr 2026 13:00:23 +0000
Message-ID: <508709.c4229463932@nixpkgs.nixlore.dev>
In-Reply-To: <508709@nixpkgs.nixlore.dev>
References: <508709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508709#issuecomment-4229463932
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508709`
Commit: [`3040774c2f99756cc03c28dd78bbcb2bbd4e73f9`](https://github.com/NixOS/nixpkgs/commit/3040774c2f99756cc03c28dd78bbcb2bbd4e73f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3040774c2f99756cc03c28dd78bbcb2bbd4e73f9..pull/508709/head))
Merge: [`97cc7cc78d78a6c11c399e5af8f1a8fe2bb7b5ea`](https://github.com/NixOS/nixpkgs/commit/97cc7cc78d78a6c11c399e5af8f1a8fe2bb7b5ea)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/24282228677

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- android-translation-layer
- art-standalone
- libubox-wolfssl
- rpcs3
- uhttpd
- ustream-ssl-wolfssl
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- libubox-wolfssl
- rpcs3
- uhttpd
- ustream-ssl-wolfssl
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- libubox-wolfssl
- uhttpd
- ustream-ssl-wolfssl
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib

---

Error logs: `x86_64-darwin`

wolfssl
<pre># SKIP:  7
# XFAIL: 0
# FAIL:  9
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
Some test(s) failed.  Please report this to https://github.com/wolfssl/wolfssl/issues,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:11579: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-33882-2280340393/source&#x27;
make[3]: *** [Makefile:11714: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-33882-2280340393/source&#x27;
make[2]: *** [Makefile:11964: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-33882-2280340393/source&#x27;
make[1]: *** [Makefile:11465: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-33882-2280340393/source&#x27;
make: *** [Makefile:11966: check] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 7 packages failed to build:

- libubox-wolfssl
- uhttpd
- ustream-ssl-wolfssl
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib

---

Error logs: `aarch64-darwin`

wolfssl
<pre># SKIP:  7
# XFAIL: 0
# FAIL:  9
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
Some test(s) failed.  Please report this to https://github.com/wolfssl/wolfssl/issues,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[4]: *** [Makefile:11579: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-4607-28971800/source&#x27;
make[3]: *** [Makefile:11714: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-4607-28971800/source&#x27;
make[2]: *** [Makefile:11964: check-am] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-4607-28971800/source&#x27;
make[1]: *** [Makefile:11465: check-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-4607-28971800/source&#x27;
make: *** [Makefile:11966: check] Error 2</pre>
