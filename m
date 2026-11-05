From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.darabonba-core: 1.0.9 -> 1.0.10
Date: Thu, 05 Nov 2026 00:55:04 +0000
Message-ID: <583398.c6646561894@nixpkgs.nixlore.dev>
In-Reply-To: <583398@nixpkgs.nixlore.dev>
References: <583398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583398#issuecomment-6646561894
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583398`
Commit: `babe4870d50c4b548c33ef3f129347021f8138ca`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.huum

  ✅ 29 packages built:

- python313Packages.alibabacloud-tea-openapi
- python313Packages.alibabacloud-cs20151215
- python313Packages.darabonba-core
- python313Packages.alibabacloud-rds20140815
- python314Packages.alibabacloud-actiontrail20200706
- python314Packages.alibabacloud-cs20151215
- python314Packages.alibabacloud-ecs20140526
- python314Packages.alibabacloud-gateway-oss
- python313Packages.alibabacloud-vpc20160428
- python313Packages.alibabacloud-sas20181203
- python313Packages.alibabacloud-actiontrail20200706
- python313Packages.huum
- python313Packages.alibabacloud-sts20150401
- python313Packages.alibabacloud-ecs20140526
- python314Packages.alibabacloud-ram20150501
- python314Packages.alibabacloud-vpc20160428
- python314Packages.darabonba-core
- python314Packages.alibabacloud-tea-openapi
- python314Packages.alibabacloud-sas20181203
- python314Packages.alibabacloud-sts20150401
- python313Packages.alibabacloud-gateway-oss
- python313Packages.alibabacloud-oss20190517
- python314Packages.alibabacloud-rds20140815
- python313Packages.alibabacloud-sls20201230
- python314Packages.alibabacloud-sls20201230
- python314Packages.huum
- python313Packages.alibabacloud-ram20150501
- python314Packages.alibabacloud-oss20190517
- prowler

---

tests.home-assistant-components.huum
<pre>INFO:homeassistant.setup:Setting up http
WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO:homeassistant.components.http.config:Using stable HTTP config
INFO:homeassistant.setup:Setting up diagnostics
INFO:asyncio:&lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 33271)&gt;,)&gt; is serving
INFO:aiohttp.access:127.0.0.1 [05/Nov/2026:00:49:24 +0000] &quot;GET /api/diagnostics/config_entry/AABBCC112233 HTTP/1.1&quot; 200 2067 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
------------------------------ Captured log call -------------------------------
2026-11-05 00:49:24.519 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded diagnostics from homeassistant.components.diagnostics
2026-11-05 00:49:24.528 INFO     SyncWorker_1 homeassistant.loader:loader.py:801 Loaded http from homeassistant.components.http
2026-11-05 00:49:24.539 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2026-11-05 00:49:24.571 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-11-05 00:49:24.592 INFO     MainThread homeassistant.components.http.config:config.py:278 Using stable HTTP config
2026-11-05 00:49:24.614 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-11-05 00:49:24.650 INFO     MainThread asyncio:base_events.py:1674 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=22, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 33271)&gt;,)&gt; is serving
2026-11-05 00:49:24.727 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [05/Nov/2026:00:49:24 +0000] &quot;GET /api/diagnostics/config_entry/AABBCC112233 HTTP/1.1&quot; 200 2067 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.3&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 11 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/huum/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 33 passed in 14.75s =========================</pre>
