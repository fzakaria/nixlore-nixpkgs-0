From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-roborock: 3.19.0 -> 3.21.1
Date: Thu, 25 Dec 2025 11:02:55 +0000
Message-ID: <474056.c3691318712@nixpkgs.nixlore.dev>
In-Reply-To: <474056@nixpkgs.nixlore.dev>
References: <474056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474056#issuecomment-3691318712
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474056`
Commit: `eaa18a7d19addbfd6a2e118f3782ea95df85b26b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.roborock

  :white_check_mark: 4 packages built:

- python312Packages.python-roborock
- python312Packages.python-roborock.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.roborock
<pre>INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.loader:Loaded http from homeassistant.components.http
INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=31, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 34531)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [25/Dec/2025:11:01:57 +0000] &quot;GET /api/diagnostics/config_entry/01KDAJRBY9X1WKPCP5M8JEZ13N HTTP/1.1&quot; 200 36586 &quot;-&quot; &quot;Python/3.13 aiohttp/3.13.2&quot;
------------------------------ Captured log call -------------------------------
2025-12-25 11:01:57.848 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded diagnostics from homeassistant.components.diagnostics
2025-12-25 11:01:57.850 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded http from homeassistant.components.http
2025-12-25 11:01:57.853 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2025-12-25 11:01:57.859 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2025-12-25 11:01:57.862 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2025-12-25 11:01:57.866 INFO     MainThread asyncio:base_events.py:1661 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=31, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 34531)&gt;,)&gt; is serving
2025-12-25 11:01:57.936 INFO     MainThread aiohttp.access:web_log.py:214 127.0.0.1 [25/Dec/2025:11:01:57 +0000] &quot;GET /api/diagnostics/config_entry/01KDAJRBY9X1WKPCP5M8JEZ13N HTTP/1.1&quot; 200 36586 &quot;-&quot; &quot;Python/3.13 aiohttp/3.13.2&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 2 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/roborock/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 94 passed in 12.48s =========================</pre>
