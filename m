From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.coincurve: fix build, modernize
Date: Tue, 26 Aug 2025 11:33:52 +0000
Message-ID: <437071.c3223791998@nixpkgs.nixlore.dev>
In-Reply-To: <437071@nixpkgs.nixlore.dev>
References: <437071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437071#issuecomment-3223791998
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437071`
Commit: `f688ab8422c78678a55a14a336273abf265a31b1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 52 packages built:

- basicswap
- basicswap.dist
- echidna
- electrum
- electrum-grs
- electrum-grs.dist
- electrum.dist
- python312Packages.bip-utils
- python312Packages.bip-utils.dist
- python312Packages.bip32
- python312Packages.bip32.dist
- python312Packages.coincurve
- python312Packages.coincurve.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-keyfile
- python312Packages.eth-keyfile.dist
- python312Packages.eth-keys
- python312Packages.eth-keys.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.ledger-bitcoin
- python312Packages.ledger-bitcoin.dist
- python312Packages.py-evm
- python312Packages.py-evm.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.bip-utils
- python313Packages.bip-utils.dist
- python313Packages.bip32
- python313Packages.bip32.dist
- python313Packages.coincurve
- python313Packages.coincurve.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-keyfile
- python313Packages.eth-keyfile.dist
- python313Packages.eth-keys
- python313Packages.eth-keys.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.ledger-bitcoin
- python313Packages.ledger-bitcoin.dist
- python313Packages.py-evm
- python313Packages.py-evm.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.web3
- python313Packages.web3.dist
- zeronet-conservancy

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.52 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 8.97s

error: test failed, to rerun pass `--test electrum`</pre>

blockstream-electrs failure is pre-existing.
