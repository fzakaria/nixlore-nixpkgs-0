From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylamarzocco: 2.5.2 -> 2.5.6
Date: Mon, 09 Nov 2026 10:32:10 +0000
Message-ID: <585350.c6737816883@nixpkgs.nixlore.dev>
In-Reply-To: <585350@nixpkgs.nixlore.dev>
References: <585350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585350#issuecomment-6737816883
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585350`
Commit: `bce6ce619d18d4aad8fc1bd607b7a1d1f355767f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  ✅ 2 packages built:

- python314Packages.pylamarzocco
- python313Packages.pylamarzocco

---

tests.home-assistant-components.lamarzocco
<pre>2026-11-09 10:31:56.352 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.lamarzocco entity: sensor.gs012345_total_flushes_done
2026-11-09 10:31:56.352 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-11-09 10:31:56.353 INFO     MainThread homeassistant.components.update:entity_platform.py:484 Setting up lamarzocco.update
2026-11-09 10:31:56.354 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new update.lamarzocco entity: update.gs012345_machine_firmware
2026-11-09 10:31:56.354 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new update.lamarzocco entity: update.gs012345_gateway_firmware
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=24, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 38957)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [09/Nov/2026:10:31:56 +0000] &quot;GET /api/diagnostics/config_entry/01M6ZXTNN2GZMS80E9Z0YVAZGG HTTP/1.1&quot; 200 25730 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.5&quot;
------------------------------ Captured log call -------------------------------
2026-11-09 10:31:56.357 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded diagnostics from homeassistant.components.diagnostics
2026-11-09 10:31:56.358 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-11-09 10:31:56.362 INFO     MainThread asyncio:base_events.py:1676 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=24, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 38957)&gt;,)&gt; is serving
2026-11-09 10:31:56.366 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [09/Nov/2026:10:31:56 +0000] &quot;GET /api/diagnostics/config_entry/01M6ZXTNN2GZMS80E9Z0YVAZGG HTTP/1.1&quot; 200 25730 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.5&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 98 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/lamarzocco/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 94 passed in 13.14s =========================</pre>
