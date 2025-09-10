From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.construct-classes: 0.1.2 -> 0.2.2
Date: Wed, 10 Sep 2025 18:02:22 +0000
Message-ID: <441839.c3275986636@nixpkgs.nixlore.dev>
In-Reply-To: <441839@nixpkgs.nixlore.dev>
References: <441839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441839#issuecomment-3275986636
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441839`
Commit: `6713f41eeefe6774974bf740830d8b4d640ba4d4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 20 packages built:

- electron-cash
- electron-cash.dist
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- python312Packages.construct-classes
- python312Packages.construct-classes.dist
- python312Packages.trezor
- python312Packages.trezor-agent
- python312Packages.trezor-agent.dist
- python312Packages.trezor.dist
- python313Packages.construct-classes
- python313Packages.construct-classes.dist
- trezorctl (python313Packages.trezor)
- trezor-agent (python313Packages.trezor-agent)
- trezor-agent.dist (python313Packages.trezor-agent.dist)
- trezorctl.dist (python313Packages.trezor.dist)

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  0.84 | I | daemon.Daemon | stopped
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

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.32s

error: test failed, to rerun pass `--test electrum`</pre>
