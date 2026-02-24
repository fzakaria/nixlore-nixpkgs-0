From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Tue, 24 Feb 2026 10:56:16 +0000
Message-ID: <492176.c3950847716@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176#issuecomment-3950847716
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tor builds on darwin: https://hydra.nixos.org/job/nixpkgs/unstable/tor.aarch64-darwin

Can you check if this PR breaks it or GHA runners are unreliable?

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492176`
Commit: [`87d79ab310b1f73c74c55c833a51a28461654cc5`](https://github.com/NixOS/nixpkgs/commit/87d79ab310b1f73c74c55c833a51a28461654cc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87d79ab310b1f73c74c55c833a51a28461654cc5..pull/492176/head))
Merge: [`cb5be60cb09666dd187be49a1c47ba32f313dd9f`](https://github.com/NixOS/nixpkgs/commit/cb5be60cb09666dd187be49a1c47ba32f313dd9f)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/22346795321

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- onionshare
- onionshare.dist
- tor
- tor.geoip

---

Error logs: `x86_64-darwin`

tor
<pre>FAIL src/test/unittest_part8.sh (exit status: 1)

============================================================================
Testsuite summary for tor 0.4.9.5
============================================================================
# TOTAL: 25
# PASS:  19
# SKIP:  5
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
make[2]: *** [Makefile:23694: test-suite.log] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-8193-1806805859/tor-0.4.9.5&#x27;
make[1]: *** [Makefile:23802: check-TESTS] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-8193-1806805859/tor-0.4.9.5&#x27;
make: *** [Makefile:24232: check-am] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- onionshare
- onionshare.dist
- tor
- tor.geoip

---

Error logs: `aarch64-darwin`

tor
<pre>FAIL src/test/unittest_part8.sh (exit status: 1)

============================================================================
Testsuite summary for tor 0.4.9.5
============================================================================
# TOTAL: 25
# PASS:  19
# SKIP:  5
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
============================================================================
make[2]: *** [Makefile:23694: test-suite.log] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-5336-2284925813/tor-0.4.9.5&#x27;
make[1]: *** [Makefile:23802: check-TESTS] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-5336-2284925813/tor-0.4.9.5&#x27;
make: *** [Makefile:24232: check-am] Error 2</pre>
