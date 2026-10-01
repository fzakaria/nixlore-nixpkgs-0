From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.demetriek: 1.3.0 -> 1.4.1
Date: Thu, 01 Oct 2026 21:52:46 +0000
Message-ID: <569187.c5941408165@nixpkgs.nixlore.dev>
In-Reply-To: <569187@nixpkgs.nixlore.dev>
References: <569187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569187#issuecomment-5941408165
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569187`
Commit: `8251949e5f9d3e40edaa68f65e2e16a0d8a68319`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.lametric

  ✅ 2 packages built:

- python314Packages.demetriek
- python313Packages.demetriek

---

tests.home-assistant-components.lametric
<pre>2026-10-01 21:52:22.866 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded notify from homeassistant.components.notify
2026-10-01 21:52:22.867 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded repairs from homeassistant.components.repairs
2026-10-01 21:52:22.868 INFO     MainThread homeassistant.setup:setup.py:393 Setting up repairs
2026-10-01 21:52:22.868 INFO     MainThread homeassistant.setup:setup.py:393 Setting up notify
2026-10-01 21:52:22.869 INFO     MainThread homeassistant.components.notify:legacy.py:92 Setting up notify.lametric
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded diagnostics from homeassistant.components.diagnostics
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 45413)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [01/Oct/2026:21:52:22 +0000] &quot;GET /api/diagnostics/config_entry/01M3WQ8J9F8YR062S6CJM0CXJG HTTP/1.1&quot; 200 3120 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
------------------------------ Captured log call -------------------------------
2026-10-01 21:52:22.871 INFO     SyncWorker_0 homeassistant.loader:loader.py:796 Loaded diagnostics from homeassistant.components.diagnostics
2026-10-01 21:52:22.872 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-10-01 21:52:22.875 INFO     MainThread asyncio:base_events.py:1669 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 45413)&gt;,)&gt; is serving
2026-10-01 21:52:22.884 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [01/Oct/2026:21:52:22 +0000] &quot;GET /api/diagnostics/config_entry/01M3WQ8J9F8YR062S6CJM0CXJG HTTP/1.1&quot; 200 3120 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 2 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/lametric/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 54 passed in 3.47s =========================</pre>
