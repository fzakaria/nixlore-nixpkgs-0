From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-python-client: 1.4.0 -> 1.5.0
Date: Tue, 20 Oct 2026 17:14:50 +0000
Message-ID: <576473.c6296723614@nixpkgs.nixlore.dev>
In-Reply-To: <576473@nixpkgs.nixlore.dev>
References: <576473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576473#issuecomment-6296723614
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576473`
Commit: `1cbd299f27c3ba4f1368c4a543c18b8b054ee016`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- tests.home-assistant-components.matter
- tests.home-assistant-components.overseerr

  ✅ 27 packages built:

- python314Packages.matter-python-client
- python313Packages.matter-python-client
- tests.home-assistant-components.automation
- tests.home-assistant-components.alexa
- tests.home-assistant-components.cast
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.loqed
- tests.home-assistant-components.http
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yolink
- tests.home-assistant-components.august
- tests.home-assistant-components.default_config
- tests.home-assistant-components.cloud
- tests.home-assistant-components.yale

---

tests.home-assistant-components.matter
<pre>----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 41803)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [20/Oct/2026:17:09:30 +0000] &quot;GET /api/diagnostics/config_entry/01M5D4M7YQ3GRAHT0F25D4ZNXV/device/7a1d7b484240a1db3fadb8edebc5103a HTTP/1.1&quot; 200 20630 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
------------------------------ Captured log call -------------------------------
2026-10-20 17:09:30.379 INFO     SyncWorker_1 homeassistant.loader:loader.py:801 Loaded diagnostics from homeassistant.components.diagnostics
2026-10-20 17:09:30.380 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-10-20 17:09:30.384 INFO     MainThread asyncio:base_events.py:1674 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 41803)&gt;,)&gt; is serving
2026-10-20 17:09:30.404 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [20/Oct/2026:17:09:30 +0000] &quot;GET /api/diagnostics/config_entry/01M5D4M7YQ3GRAHT0F25D4ZNXV/device/7a1d7b484240a1db3fadb8edebc5103a HTTP/1.1&quot; 200 20630 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
--------------------------- Captured stderr teardown ---------------------------
WARNING:asyncio:Executing &lt;Task pending name=&#x27;Task-14473&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/n4kq874bnd78q2jwslfsc0k3bqi4yyfw-python3.14-pytest-asyncio-1.4.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:416&gt; cb=[_run_until_complete_cb() at /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/asyncio/runners.py:110&gt; took 0.103 seconds
---------------------------- Captured log teardown -----------------------------
2026-10-20 17:09:30.527 WARNING  MainThread asyncio:base_events.py:2057 Executing &lt;Task pending name=&#x27;Task-14473&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/n4kq874bnd78q2jwslfsc0k3bqi4yyfw-python3.14-pytest-asyncio-1.4.0/lib/python3.14/site-packages/pytest_asyncio/plugin.py:416&gt; cb=[_run_until_complete_cb() at /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/asyncio/runners.py:110&gt; took 0.103 seconds
--------------------------- snapshot report summary ----------------------------
2154 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/matter/test_diagnostics.py::test_config_entry_diagnostics - AssertionError: assert {&#x27;server&#x27;: {&#x27;...&#x27;events&#x27;: []}} == {&#x27;server&#x27;: {&#x27;...&#x27;e...
FAILED tests/components/matter/test_diagnostics.py::test_device_diagnostics[device_diagnostics] - AssertionError: assert {&#x27;server_info...ion&#x27;: 2, ...}} == {&#x27;server_info...io...
============= 2 failed, 497 passed, 1 skipped in 344.33s (0:05:44) =============</pre>
