From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-socks: 2.7.3 -> 2.8.0
Date: Fri, 12 Dec 2025 21:37:00 +0000
Message-ID: <469897.c3648223639@nixpkgs.nixlore.dev>
In-Reply-To: <469897@nixpkgs.nixlore.dev>
References: <469897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469897#issuecomment-3648223639
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#469897](https://github.com/NixOS/nixpkgs/pull/469897)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469897`
Commit: [`c028d760c6ff61b77da6e9f7b53016564413b837`](https://github.com/NixOS/nixpkgs/commit/c028d760c6ff61b77da6e9f7b53016564413b837) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c028d760c6ff61b77da6e9f7b53016564413b837..pull/469897/head))
Merge: [`36e2f32e65af65427191c966b79d71a37bb148d8`](https://github.com/NixOS/nixpkgs/commit/36e2f32e65af65427191c966b79d71a37bb148d8)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/20179261661

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 1 package failed to build:

- blockstream-electrs

  :white_check_mark: 89 packages built:

- electrum
- electrum.dist
- heisenbridge
- heisenbridge.dist
- home-assistant-component-tests.matrix
- lacus
- lacus.dist
- maigret
- maigret.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.aiobtclientapi
- python312Packages.aiobtclientapi.dist
- python312Packages.aiobtclientrpc
- python312Packages.aiobtclientrpc.dist
- python312Packages.aiogram
- python312Packages.aiogram.dist
- python312Packages.aiohttp-socks
- python312Packages.aiohttp-socks.dist
- python312Packages.asyncwhois
- python312Packages.asyncwhois.dist
- python312Packages.electrum-aionostr
- python312Packages.electrum-aionostr.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.python-socks
- python312Packages.python-socks.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.urllib3-future
- python312Packages.urllib3-future.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- python313Packages.aiobtclientapi
- python313Packages.aiobtclientapi.dist
- python313Packages.aiobtclientrpc
- python313Packages.aiobtclientrpc.dist
- python313Packages.aiogram
- python313Packages.aiogram.dist
- python313Packages.aiohttp-socks
- python313Packages.aiohttp-socks.dist
- python313Packages.asyncwhois
- python313Packages.asyncwhois.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.httpx-socks
- python313Packages.httpx-socks.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.matrix-nio
- python313Packages.matrix-nio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.python-socks
- python313Packages.python-socks.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.zulip
- python313Packages.zulip.dist
- searxng
- searxng.dist
- upsies
- upsies.dist
- visidata
- visidata.dist
- zulip-term
- zulip-term.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.58 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (10726) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.87s

error: test failed, to rerun pass `--test electrum`</pre>

---
### `aarch64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :white_check_mark: 89 packages built:

- electrum
- electrum.dist
- heisenbridge
- heisenbridge.dist
- home-assistant-component-tests.matrix
- lacus
- lacus.dist
- maigret
- maigret.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.aiobtclientapi
- python312Packages.aiobtclientapi.dist
- python312Packages.aiobtclientrpc
- python312Packages.aiobtclientrpc.dist
- python312Packages.aiogram
- python312Packages.aiogram.dist
- python312Packages.aiohttp-socks
- python312Packages.aiohttp-socks.dist
- python312Packages.asyncwhois
- python312Packages.asyncwhois.dist
- python312Packages.electrum-aionostr
- python312Packages.electrum-aionostr.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.python-socks
- python312Packages.python-socks.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.urllib3-future
- python312Packages.urllib3-future.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- python313Packages.aiobtclientapi
- python313Packages.aiobtclientapi.dist
- python313Packages.aiobtclientrpc
- python313Packages.aiobtclientrpc.dist
- python313Packages.aiogram
- python313Packages.aiogram.dist
- python313Packages.aiohttp-socks
- python313Packages.aiohttp-socks.dist
- python313Packages.asyncwhois
- python313Packages.asyncwhois.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.httpx-socks
- python313Packages.httpx-socks.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.matrix-nio
- python313Packages.matrix-nio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.python-socks
- python313Packages.python-socks.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python313Packages.zulip
- python313Packages.zulip.dist
- searxng
- searxng.dist
- upsies
- upsies.dist
- visidata
- visidata.dist
- zulip-term
- zulip-term.dist

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 10 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 42 packages failed to build:

- electrum
- electrum.dist
- lacus
- lacus.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python313Packages.aiobtclientapi
- python313Packages.aiobtclientapi.dist
- python313Packages.aiobtclientrpc
- python313Packages.aiobtclientrpc.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.matrix-nio
- python313Packages.matrix-nio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.zulip
- python313Packages.zulip.dist
- searxng
- searxng.dist
- upsies
- upsies.dist
- visidata
- visidata.dist
- zulip-term
- zulip-term.dist

  :white_check_mark: 40 packages built:

- heisenbridge
- heisenbridge.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.aiobtclientapi
- python312Packages.aiobtclientapi.dist
- python312Packages.aiobtclientrpc
- python312Packages.aiobtclientrpc.dist
- python312Packages.aiogram
- python312Packages.aiogram.dist
- python312Packages.aiohttp-socks
- python312Packages.aiohttp-socks.dist
- python312Packages.asyncwhois
- python312Packages.asyncwhois.dist
- python312Packages.electrum-aionostr
- python312Packages.electrum-aionostr.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.python-socks
- python312Packages.python-socks.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- python313Packages.aiogram
- python313Packages.aiogram.dist
- python313Packages.aiohttp-socks
- python313Packages.aiohttp-socks.dist
- python313Packages.asyncwhois
- python313Packages.asyncwhois.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.httpx-socks
- python313Packages.httpx-socks.dist
- python313Packages.python-socks
- python313Packages.python-socks.dist

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 10 packages marked as broken and skipped:

- electrum-grs
- electrum-grs.dist
- electrum-ltc
- electrum-ltc.dist
- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 46 packages failed to build:

- electrum
- electrum.dist
- lacus
- lacus.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python313Packages.aiobtclientapi
- python313Packages.aiobtclientapi.dist
- python313Packages.aiobtclientrpc
- python313Packages.aiobtclientrpc.dist
- python313Packages.aiogram
- python313Packages.aiogram.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.httpx-socks
- python313Packages.httpx-socks.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.matrix-nio
- python313Packages.matrix-nio.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.zulip
- python313Packages.zulip.dist
- searxng
- searxng.dist
- upsies
- upsies.dist
- visidata
- visidata.dist
- zulip-term
- zulip-term.dist

  :white_check_mark: 36 packages built:

- heisenbridge
- heisenbridge.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.aiobtclientapi
- python312Packages.aiobtclientapi.dist
- python312Packages.aiobtclientrpc
- python312Packages.aiobtclientrpc.dist
- python312Packages.aiogram
- python312Packages.aiogram.dist
- python312Packages.aiohttp-socks
- python312Packages.aiohttp-socks.dist
- python312Packages.asyncwhois
- python312Packages.asyncwhois.dist
- python312Packages.electrum-aionostr
- python312Packages.electrum-aionostr.dist
- python312Packages.httpx-socks
- python312Packages.httpx-socks.dist
- python312Packages.matrix-nio
- python312Packages.matrix-nio.dist
- python312Packages.niquests
- python312Packages.niquests.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.python-socks
- python312Packages.python-socks.dist
- python312Packages.zulip
- python312Packages.zulip.dist
- python313Packages.aiohttp-socks
- python313Packages.aiohttp-socks.dist
- python313Packages.asyncwhois
- python313Packages.asyncwhois.dist
- python313Packages.electrum-aionostr
- python313Packages.electrum-aionostr.dist
- python313Packages.python-socks
- python313Packages.python-socks.dist

---

Error logs: `aarch64-darwin`

python313Packages.aiogram
<pre>set() {&#x27;result&#x27;, &#x27;ip&#x27;}
set() {&#x27;result&#x27;, &#x27;ip&#x27;}
set() {&#x27;result&#x27;, &#x27;ip&#x27;}
set() {&#x27;result&#x27;, &#x27;ip&#x27;}
set() {&#x27;result&#x27;, &#x27;ip&#x27;}
set() {&#x27;result&#x27;, &#x27;ip&#x27;}
set() {&#x27;ip_range&#x27;, &#x27;ip&#x27;}
set() {&#x27;ip_range&#x27;, &#x27;ip&#x27;}
set() {&#x27;ip_range&#x27;, &#x27;ip&#x27;}
set() {&#x27;ip_range&#x27;, &#x27;ip&#x27;}
set() {&#x27;ip_range&#x27;, &#x27;ip&#x27;}

collected 1700 items

tests/test_api/test_client/test_api_server.py .........                  [  0%]
tests/test_api/test_client/test_bot.py ..................                [  1%]
tests/test_api/test_client/test_context_controller.py .....              [  1%]
tests/test_api/test_client/test_default.py ........                      [  2%]
tests/test_api/test_client/test_session/test_aiohttp_session.py ........ [  2%]
..</pre>
