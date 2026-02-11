From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ledger-bitcoin: add missing hidapi dependency
Date: Wed, 11 Feb 2026 22:24:05 +0000
Message-ID: <489472.c3887559245@nixpkgs.nixlore.dev>
In-Reply-To: <489472@nixpkgs.nixlore.dev>
References: <489472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489472#issuecomment-3887559245
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489472`
Commit: `4f2971fd5a0e185757ac907dd7e773aec65b6a36`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 7 packages built:

- electrum
- electrum.dist
- nixpkgs-manual
- python313Packages.ledger-bitcoin
- python313Packages.ledger-bitcoin.dist
- python314Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.23 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (11807) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.12s

error: test failed, to rerun pass `--test electrum`</pre>

`blockstream-electrs` is already broken on master so that is not caused by this change.
