From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylamarzocco: 2.4.4 -> 2.5.2
Date: Mon, 05 Oct 2026 13:57:10 +0000
Message-ID: <570471.c5995951709@nixpkgs.nixlore.dev>
In-Reply-To: <570471@nixpkgs.nixlore.dev>
References: <570471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570471#issuecomment-5995951709
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570471`
Commit: `e5e5ccc96725af0cdbfa1b0811f84d31dce37270`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  ✅ 2 packages built:

- python313Packages.pylamarzocco
- python314Packages.pylamarzocco

---

tests.home-assistant-components.lamarzocco
<pre>2026-10-05 11:23:52.926 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new switch.lamarzocco entity: switch.gs012345_steam_boiler
2026-10-05 11:23:52.926 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new switch.lamarzocco entity: switch.gs012345_smart_standby_enabled
2026-10-05 11:23:52.926 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new switch.lamarzocco entity: switch.gs012345_auto_on_off_os2oswx
2026-10-05 11:23:52.926 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new switch.lamarzocco entity: switch.gs012345_auto_on_off_axfz5bj
2026-10-05 11:23:52.926 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new switch.lamarzocco entity: switch.gs012345
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=24, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 33973)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [05/Oct/2026:11:23:52 +0000] &quot;GET /api/diagnostics/config_entry/01M45WWM5YE10MDTNWDAMY13WP HTTP/1.1&quot; 200 25728 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
------------------------------ Captured log call -------------------------------
2026-10-05 11:23:52.929 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded diagnostics from homeassistant.components.diagnostics
2026-10-05 11:23:52.931 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-10-05 11:23:52.934 INFO     MainThread asyncio:base_events.py:1669 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=24, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 33973)&gt;,)&gt; is serving
2026-10-05 11:23:52.940 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [05/Oct/2026:11:23:52 +0000] &quot;GET /api/diagnostics/config_entry/01M45WWM5YE10MDTNWDAMY13WP HTTP/1.1&quot; 200 25728 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 98 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/lamarzocco/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 94 passed in 12.76s =========================</pre>
