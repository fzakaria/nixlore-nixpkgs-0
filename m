From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.pyaes: raise on default IV
Date: Mon, 02 Mar 2026 12:57:25 +0000
Message-ID: <495815.c3984241921@nixpkgs.nixlore.dev>
In-Reply-To: <495815@nixpkgs.nixlore.dev>
References: <495815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495815#issuecomment-3984241921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495815`
Commit: `3e5c1466012d72607b667bfe7c6f24a68a61a1f9`

---
### `x86_64-linux`

  :fast_forward: 22 packages marked as broken and skipped:

- electron-cash
- electron-cash.dist
- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- hwi
- hwi.dist
- mautrix-telegram
- mautrix-telegram.dist
- python312Packages.ckcc-protocol
- python312Packages.ckcc-protocol.dist
- python312Packages.hwi
- python312Packages.hwi.dist
- python312Packages.pysatochip
- python312Packages.pysatochip.dist
- python313Packages.ckcc-protocol
- python313Packages.ckcc-protocol.dist
- python313Packages.hwi
- python313Packages.hwi.dist
- python313Packages.pysatochip
- python313Packages.pysatochip.dist

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 66 packages built:

- audible-cli
- audible-cli.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- electrum
- electrum.dist
- high-tide
- home-assistant-component-tests.crownstone
- localstack
- localstack.dist
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mtprotoproxy
- mycli
- mycli.dist
- myfitnesspal (python313Packages.myfitnesspal)
- myfitnesspal.dist (python313Packages.myfitnesspal.dist)
- python312Packages.audible
- python312Packages.audible.dist
- python312Packages.browser-cookie3
- python312Packages.browser-cookie3.dist
- python312Packages.crownstone-core
- python312Packages.crownstone-core.dist
- python312Packages.crownstone-uart
- python312Packages.crownstone-uart.dist
- python312Packages.hydrogram
- python312Packages.hydrogram.dist
- python312Packages.localstack-ext
- python312Packages.localstack-ext.dist
- python312Packages.myfitnesspal
- python312Packages.myfitnesspal.dist
- python312Packages.pyaes
- python312Packages.pyaes.dist
- python312Packages.pyrogram
- python312Packages.pyrogram.dist
- python312Packages.telethon
- python312Packages.telethon.dist
- python312Packages.tidalapi
- python312Packages.tidalapi.dist
- python313Packages.audible
- python313Packages.audible.dist
- python313Packages.browser-cookie3
- python313Packages.browser-cookie3.dist
- python313Packages.crownstone-core
- python313Packages.crownstone-core.dist
- python313Packages.crownstone-uart
- python313Packages.crownstone-uart.dist
- python313Packages.hydrogram
- python313Packages.hydrogram.dist
- python313Packages.localstack-ext
- python313Packages.localstack-ext.dist
- python313Packages.pyaes
- python313Packages.pyaes.dist
- python313Packages.pyrogram
- python313Packages.pyrogram.dist
- python313Packages.telethon
- python313Packages.telethon.dist
- python313Packages.tidalapi
- python313Packages.tidalapi.dist
- tauon
- tauon.dist
- tg-archive
- tg-archive.dist
- wapiti
- wapiti.dist
- zeronet-conservancy

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.74 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (10738) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 15.80s

error: test failed, to rerun pass `--test electrum`</pre>
