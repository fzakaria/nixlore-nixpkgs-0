From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: 1.55.0 -> 1.56.0
Date: Wed, 23 Jul 2025 10:47:34 +0000
Message-ID: <427628.c3106959129@nixpkgs.nixlore.dev>
In-Reply-To: <427628@nixpkgs.nixlore.dev>
References: <427628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427628#issuecomment-3106959129
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427628`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16468339282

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
<pre>[----------] Global test environment tear-down
[==========] 2451 tests from 132 test suites ran. (59531 ms total)
[  PASSED  ] 2443 tests.
[  SKIPPED ] 3 tests, listed below:
[  SKIPPED ] AddrFamily/BIODgramTest.SocketDatagramSetPeer/1
[  SKIPPED ] AddrFamily/BIODgramTest.SocketDatagramSetConnected/1
[  SKIPPED ] AddrFamily/BIODgramTest.SocketDatagramConnect/1
[  FAILED  ] 5 tests, listed below:
[  FAILED  ] BIOTest.SocketConnect
[  FAILED  ] BIOTest.SocketNonBlocking
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramSetPeer/0, where GetParam() = 2
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramSetConnected/0, where GetParam() = 2
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramConnect/0, where GetParam() = 2

 5 FAILED TESTS
  YOU HAVE 4 DISABLED TESTS

FAILED: CMakeFiles/run_minimal_tests /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/CMakeFiles/run_minimal_tests
cd /tmp/nix-build-aws-lc-1.56.0.drv-0/source && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/crypto/crypto_test && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/crypto/urandom_test && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/ssl/ssl_test
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- aws-lc
- aws-lc.bin
- aws-lc.dev

---

Error logs: `aarch64-darwin`

aws-lc
<pre>[----------] Global test environment tear-down
[==========] 2453 tests from 133 test suites ran. (32330 ms total)
[  PASSED  ] 2445 tests.
[  SKIPPED ] 3 tests, listed below:
[  SKIPPED ] AddrFamily/BIODgramTest.SocketDatagramSetPeer/1
[  SKIPPED ] AddrFamily/BIODgramTest.SocketDatagramSetConnected/1
[  SKIPPED ] AddrFamily/BIODgramTest.SocketDatagramConnect/1
[  FAILED  ] 5 tests, listed below:
[  FAILED  ] BIOTest.SocketConnect
[  FAILED  ] BIOTest.SocketNonBlocking
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramSetPeer/0, where GetParam() = 2
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramSetConnected/0, where GetParam() = 2
[  FAILED  ] AddrFamily/BIODgramTest.SocketDatagramConnect/0, where GetParam() = 2

 5 FAILED TESTS
  YOU HAVE 3 DISABLED TESTS

FAILED: CMakeFiles/run_minimal_tests /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/CMakeFiles/run_minimal_tests
cd /tmp/nix-build-aws-lc-1.56.0.drv-0/source && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/crypto/crypto_test && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/crypto/urandom_test && /tmp/nix-build-aws-lc-1.56.0.drv-0/source/build/ssl/ssl_test
ninja: build stopped: subcommand failed.</pre>
