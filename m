From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devialet: 1.5.7 -> 1.6.0
Date: Sat, 28 Nov 2026 09:23:59 +0000
Message-ID: <594508.c7237213962@nixpkgs.nixlore.dev>
In-Reply-To: <594508@nixpkgs.nixlore.dev>
References: <594508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594508#issuecomment-7237213962
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594508`
Commit: `5604005d9a3a02feee9e36c3094b4402147360c5`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.devialet

  ✅ 2 packages built:

- python313Packages.devialet
- python314Packages.devialet

---

tests.home-assistant-components.devialet
<pre>INFO:homeassistant.components.http.config:Using stable HTTP config
INFO:homeassistant.setup:Setting up media_player
INFO:homeassistant.components.media_player:Setting up devialet.media_player
INFO:homeassistant.helpers.entity_registry:Registered new media_player.devialet entity: media_player.livingroom
------------------------------ Captured log call -------------------------------
2026-11-28 09:23:45.554 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded homeassistant from homeassistant.components.homeassistant
2026-11-28 09:23:45.554 INFO     MainThread homeassistant.setup:setup.py:389 Setting up homeassistant
2026-11-28 09:23:45.558 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded devialet from homeassistant.components.devialet
2026-11-28 09:23:45.559 INFO     MainThread homeassistant.setup:setup.py:389 Setting up devialet
2026-11-28 09:23:45.561 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded media_player from homeassistant.components.media_player
2026-11-28 09:23:45.562 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded http from homeassistant.components.http
2026-11-28 09:23:45.563 INFO     MainThread homeassistant.setup:setup.py:389 Setting up http
2026-11-28 09:23:45.563 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-11-28 09:23:45.563 INFO     MainThread homeassistant.components.http.config:config.py:295 Using stable HTTP config
2026-11-28 09:23:45.565 INFO     MainThread homeassistant.setup:setup.py:389 Setting up media_player
2026-11-28 09:23:45.567 INFO     MainThread homeassistant.components.media_player:entity_platform.py:491 Setting up devialet.media_player
2026-11-28 09:23:45.568 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new media_player.devialet entity: media_player.livingroom
=========================== short test summary info ============================
FAILED tests/components/devialet/test_media_player.py::test_media_player_playing - assert 425.653 == 425653
========================= 1 failed, 12 passed in 0.57s =========================</pre>
