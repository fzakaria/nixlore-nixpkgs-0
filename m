From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother: 6.1.2 -> 6.2.0
Date: Thu, 24 Sep 2026 23:27:08 +0000
Message-ID: <566672.c5823951311@nixpkgs.nixlore.dev>
In-Reply-To: <566672@nixpkgs.nixlore.dev>
References: <566672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566672#issuecomment-5823951311
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566672`
Commit: `f140b4fe39d42ebe79cbac0f771f79c3fe943f7a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.brother

  ✅ 2 packages built:

- python314Packages.brother
- python313Packages.brother

---

tests.home-assistant-components.brother
<pre>2026-09-24 23:26:43.423 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_fuser_remaining_lifetime
2026-09-24 23:26:43.424 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_pf_kit_1_remaining_lifetime
2026-09-24 23:26:43.425 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_black_toner_remaining
2026-09-24 23:26:43.427 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_cyan_toner_remaining
2026-09-24 23:26:43.427 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_magenta_toner_remaining
2026-09-24 23:26:43.428 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_yellow_toner_remaining
2026-09-24 23:26:43.429 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.brother entity: sensor.hl_l2340dw_uptime
2026-09-24 23:26:43.434 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded diagnostics from homeassistant.components.diagnostics
2026-09-24 23:26:43.441 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded http from homeassistant.components.http
2026-09-24 23:26:43.448 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2026-09-24 23:26:43.460 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-09-24 23:26:43.473 INFO     MainThread homeassistant.components.http.config:config.py:274 Using stable HTTP config
2026-09-24 23:26:43.485 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-09-24 23:26:43.508 INFO     MainThread asyncio:base_events.py:1669 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=26, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 45309)&gt;,)&gt; is serving
2026-09-24 23:26:43.528 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [24/Sep/2026:23:26:43 +0000] &quot;GET /api/diagnostics/config_entry/01M3AVW8SDY6QD0Y4JSBY62KAM HTTP/1.1&quot; 200 3857 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 56 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/brother/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 32 passed in 15.47s =========================</pre>
