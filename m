From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] tor: 0.4.9.8 -> 0.4.9.9
Date: Mon, 01 Jun 2026 18:52:34 +0000
Message-ID: <526817.c4595541237@nixpkgs.nixlore.dev>
In-Reply-To: <526817@nixpkgs.nixlore.dev>
References: <526817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526817#issuecomment-4595541237
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526817`
Commit: [`758214ba77e4b79a85d00ef0980e9cb9b8b4c32c`](https://github.com/NixOS/nixpkgs/commit/758214ba77e4b79a85d00ef0980e9cb9b8b4c32c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/758214ba77e4b79a85d00ef0980e9cb9b8b4c32c..pull/526817/head))
Merge: [`c73ddfe1c43f55c78bdd838686cf0c4dddd8a0e7`](https://github.com/NixOS/nixpkgs/commit/c73ddfe1c43f55c78bdd838686cf0c4dddd8a0e7)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26773913494

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- bisq2
- briar-desktop
- carburetor
- cwtch-ui
- cwtch-ui.debug
- cwtch-ui.pubcache
- feather
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- sparrow
- tor
- tor.geoip
- tractor
- tractor.dist
- trezor-suite
- wahay

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- bisq2
- carburetor
- feather
- onionshare
- onionshare-gui
- onionshare-gui.dist
- onionshare.dist
- sparrow
- tor
- tor.geoip
- tractor
- tractor.dist
- trezor-suite
- wahay

---
### `x86_64-darwin` (sandbox = true)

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
Testsuite summary for tor 0.4.9.9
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
make[2]: Leaving directory &#x27;/nix/build/nix-68176-1795640189/tor-0.4.9.9&#x27;
make[1]: *** [Makefile:23802: check-TESTS] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-68176-1795640189/tor-0.4.9.9&#x27;
make: *** [Makefile:24232: check-am] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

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
Testsuite summary for tor 0.4.9.9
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
make[2]: Leaving directory &#x27;/nix/build/nix-5204-4201550744/tor-0.4.9.9&#x27;
make[1]: *** [Makefile:23802: check-TESTS] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-5204-4201550744/tor-0.4.9.9&#x27;
make: *** [Makefile:24232: check-am] Error 2</pre>
