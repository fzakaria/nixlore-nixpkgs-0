From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiorpcx: fix tests on python 3.14
Date: Tue, 12 May 2026 08:50:36 +0000
Message-ID: <519282.c4428848093@nixpkgs.nixlore.dev>
In-Reply-To: <519282@nixpkgs.nixlore.dev>
References: <519282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519282#issuecomment-4428848093
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519282`
Commit: [`5b09b5136009544088ea8fe9a418c02138fb719a`](https://github.com/NixOS/nixpkgs/commit/5b09b5136009544088ea8fe9a418c02138fb719a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b09b5136009544088ea8fe9a418c02138fb719a..pull/519282/head))
Merge: [`4f30a4b4e8f1fdcd9a2dd7056e7f32101a471b33`](https://github.com/NixOS/nixpkgs/commit/4f30a4b4e8f1fdcd9a2dd7056e7f32101a471b33)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25722330760

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 12 packages built:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.03 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (11788) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.80s

error: test failed, to rerun pass `--test electrum`</pre>

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :white_check_mark: 12 packages built:

- charge-lnd
- charge-lnd.dist
- electrum
- electrum.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 2 packages failed to build:

- electrum
- electrum.dist

  :white_check_mark: 10 packages built:

- charge-lnd
- charge-lnd.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 4 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist

  :x: 2 packages failed to build:

- electrum
- electrum.dist

  :white_check_mark: 10 packages built:

- charge-lnd
- charge-lnd.dist
- python313Packages.aiorpcx
- python313Packages.aiorpcx.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python314Packages.aiorpcx
- python314Packages.aiorpcx.dist
- python314Packages.electrum-aionostr
- python314Packages.electrum-aionostr.dist
