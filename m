From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.huum: 0.8.3 -> 0.8.4
Date: Tue, 17 Nov 2026 00:53:25 +0000
Message-ID: <589244.c6934259215@nixpkgs.nixlore.dev>
In-Reply-To: <589244@nixpkgs.nixlore.dev>
References: <589244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589244#issuecomment-6934259215
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589244`
Commit: `50ed7dd66b0645f176564120cb35db0ccac92ac6`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.huum

  ✅ 2 packages built:

- python313Packages.huum
- python314Packages.huum

---

tests.home-assistant-components.huum
<pre>INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.components.http.config:Using stable HTTP config
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 46227)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [17/Nov/2026:00:52:30 +0000] &quot;GET /api/diagnostics/config_entry/AABBCC112233 HTTP/1.1&quot; 200 2163 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.5&quot;
------------------------------ Captured log call -------------------------------
2026-11-17 00:52:30.454 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded diagnostics from homeassistant.components.diagnostics
2026-11-17 00:52:30.455 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded http from homeassistant.components.http
2026-11-17 00:52:30.457 INFO     MainThread homeassistant.setup:setup.py:389 Setting up http
2026-11-17 00:52:30.460 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-11-17 00:52:30.462 INFO     MainThread homeassistant.components.http.config:config.py:295 Using stable HTTP config
2026-11-17 00:52:30.464 INFO     MainThread homeassistant.setup:setup.py:389 Setting up diagnostics
2026-11-17 00:52:30.467 INFO     MainThread asyncio:base_events.py:1676 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 46227)&gt;,)&gt; is serving
2026-11-17 00:52:30.471 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [17/Nov/2026:00:52:30 +0000] &quot;GET /api/diagnostics/config_entry/AABBCC112233 HTTP/1.1&quot; 200 2163 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.5&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 11 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/huum/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 33 passed in 1.28s =========================</pre>
