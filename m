From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: move NIX_LDFLAGS into env for structuredAttrs (a-k)
Date: Sat, 07 Feb 2026 00:18:59 +0000
Message-ID: <485489.c3863115771@nixpkgs.nixlore.dev>
In-Reply-To: <485489@nixpkgs.nixlore.dev>
References: <485489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485489#issuecomment-3863115771
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485489`
Commit: `887559386dc3a1c7b747cde688904ce92bb932d3`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- basicswap
- basicswap.dist
- blockstream-electrs

  :white_check_mark: 17 packages built:

- aescrypt
- bitcoin
- bitcoin-knots
- bitcoind
- bitcoind-knots
- boinc-headless
- buddy
- cargo-watch
- dino
- dnstracer
- dnstracer.man
- ecwolf
- firestarter
- iay
- keepassxc
- maude
- tamarin-prover

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.07 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (11809) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 10.36s

error: test failed, to rerun pass `--test electrum`</pre>
