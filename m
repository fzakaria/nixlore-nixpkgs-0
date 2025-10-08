From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.bitarray: 3.6.0 -> 3.7.1
Date: Wed, 08 Oct 2025 21:00:00 +0000
Message-ID: <441846.c3383219848@nixpkgs.nixlore.dev>
In-Reply-To: <441846@nixpkgs.nixlore.dev>
References: <441846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441846#issuecomment-3383219848
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441846`
Commit: `a045d873dc738219e41e312d072d8aed7d3f15f7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 137 packages built:

- cantoolz
- cantoolz.dist
- echidna
- electrum
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- electrum.dist
- esphome
- esphome.dist
- esptool
- esptool.dist
- greaseweazle
- greaseweazle.dist
- home-assistant-component-tests.airtouch5
- home-assistant-component-tests.edl21
- home-assistant-component-tests.lifx
- ki
- ki.dist
- python312Packages.ailment
- python312Packages.ailment.dist
- python312Packages.aiolifx
- python312Packages.aiolifx-connection
- python312Packages.aiolifx-connection.dist
- python312Packages.aiolifx-effects
- python312Packages.aiolifx-effects.dist
- python312Packages.aiolifx-themes
- python312Packages.aiolifx-themes.dist
- python312Packages.aiolifx.dist
- python312Packages.airtouch5py
- python312Packages.airtouch5py.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.bitarray
- python312Packages.bitarray.dist
- python312Packages.bitstring
- python312Packages.bitstring.dist
- python312Packages.cle
- python312Packages.cle.dist
- python312Packages.colbert-ai
- python312Packages.colbert-ai.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.eth-account
- python312Packages.eth-account.dist
- python312Packages.eth-tester
- python312Packages.eth-tester.dist
- python312Packages.lxmf
- python312Packages.lxmf.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- python312Packages.pyais
- python312Packages.pyais.dist
- python312Packages.pybloom-live
- python312Packages.pybloom-live.dist
- python312Packages.pysml
- python312Packages.pysml.dist
- python312Packages.pyvex
- python312Packages.pyvex.dist
- python312Packages.rns
- python312Packages.rns.dist
- python312Packages.scancode-toolkit
- python312Packages.scancode-toolkit.dist
- python312Packages.slither-analyzer
- python312Packages.slither-analyzer.dist
- python312Packages.sourmash
- python312Packages.sourmash.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python312Packages.web3
- python312Packages.web3.dist
- python313Packages.ailment
- python313Packages.ailment.dist
- python313Packages.aiolifx
- python313Packages.aiolifx-connection
- python313Packages.aiolifx-connection.dist
- python313Packages.aiolifx-effects
- python313Packages.aiolifx-effects.dist
- python313Packages.aiolifx-themes
- python313Packages.aiolifx-themes.dist
- python313Packages.aiolifx.dist
- python313Packages.airtouch5py
- python313Packages.airtouch5py.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.bitarray
- python313Packages.bitarray.dist
- python313Packages.bitstring
- python313Packages.bitstring.dist
- python313Packages.cle
- python313Packages.cle.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.eth-account
- python313Packages.eth-account.dist
- python313Packages.eth-tester
- python313Packages.eth-tester.dist
- python313Packages.lxmf
- python313Packages.lxmf.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.pyais
- python313Packages.pyais.dist
- python313Packages.pybloom-live
- python313Packages.pybloom-live.dist
- python313Packages.pysml
- python313Packages.pysml.dist
- python313Packages.pyvex
- python313Packages.pyvex.dist
- rns (python313Packages.rns)
- rns.dist (python313Packages.rns.dist)
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- slither-analyzer (python313Packages.slither-analyzer)
- slither-analyzer.dist (python313Packages.slither-analyzer.dist)
- python313Packages.sourmash
- python313Packages.sourmash.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.web3
- python313Packages.web3.dist
- resp-app
- sacad
- sacad.dist
- tribler
- tribler.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  0.97 | I | daemon.Daemon | stopped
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

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.90s

error: test failed, to rerun pass `--test electrum`</pre>
