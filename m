From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: 1.55.0 -> 1.56.0
Date: Wed, 23 Jul 2025 12:56:53 +0000
Message-ID: <427628.c3108077836@nixpkgs.nixlore.dev>
In-Reply-To: <427628@nixpkgs.nixlore.dev>
References: <427628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427628#issuecomment-3108077836
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427628`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16470976593

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- aws-lc
- aws-lc.bin
- aws-lc.dev

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 3 packages built:

- aws-lc
- aws-lc.bin
- aws-lc.dev

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- aws-lc
- aws-lc.bin
- aws-lc.dev

---

Error logs: `x86_64-darwin`

aws-lc
<pre>[ RUN      ] TrustTokenAllBadKeyTest/TrustTokenBadKeyTest.BadKey/117
[       OK ] TrustTokenAllBadKeyTest/TrustTokenBadKeyTest.BadKey/117 (23 ms)
[ RUN      ] TrustTokenAllBadKeyTest/TrustTokenBadKeyTest.BadKey/118
[       OK ] TrustTokenAllBadKeyTest/TrustTokenBadKeyTest.BadKey/118 (23 ms)
[ RUN      ] TrustTokenAllBadKeyTest/TrustTokenBadKeyTest.BadKey/119
[       OK ] TrustTokenAllBadKeyTest/TrustTokenBadKeyTest.BadKey/119 (23 ms)
[----------] 120 tests from TrustTokenAllBadKeyTest/TrustTokenBadKeyTest (1617 ms total)

[----------] Global test environment tear-down
[==========] 2451 tests from 132 test suites ran. (53806 ms total)
[  PASSED  ] 2450 tests.
[  FAILED  ] 1 test, listed below:
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramSetPeer/0, where GetParam() = 2

 1 FAILED TEST
  YOU HAVE 4 DISABLED TESTS

FAILED: CMakeFiles/run_minimal_tests /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/CMakeFiles/run_minimal_tests
cd /tmp/nix-build-aws-lc-1.56.0.drv-0/source && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/crypto/crypto_test && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/crypto/urandom_test && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/ssl/ssl_test
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- aws-lc
- aws-lc.bin
- aws-lc.dev
