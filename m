From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomealie: 1.2.0 -> 1.2.1
Date: Fri, 06 Mar 2026 19:16:51 +0000
Message-ID: <497296.c4013577303@nixpkgs.nixlore.dev>
In-Reply-To: <497296@nixpkgs.nixlore.dev>
References: <497296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497296#issuecomment-4013577303
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497296`
Commit: `5c13deb93134ec9e586fa0d7e5facd98b1c63486`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.mealie

  :white_check_mark: 4 packages built:

- python313Packages.aiomealie
- python313Packages.aiomealie.dist
- python314Packages.aiomealie
- python314Packages.aiomealie.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.mealie
<pre>2026-03-06 19:16:12.672 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new calendar.mealie entity: calendar.mealie_lunch
2026-03-06 19:16:12.672 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new calendar.mealie entity: calendar.mealie_breakfast
2026-03-06 19:16:12.672 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new calendar.mealie entity: calendar.mealie_side
2026-03-06 19:16:12.672 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new calendar.mealie entity: calendar.mealie_snack
2026-03-06 19:16:12.672 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new calendar.mealie entity: calendar.mealie_drink
2026-03-06 19:16:12.673 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new calendar.mealie entity: calendar.mealie_dessert
2026-03-06 19:16:12.673 INFO     MainThread homeassistant.setup:setup.py:393 Setting up todo
2026-03-06 19:16:12.674 INFO     MainThread homeassistant.components.todo:entity_platform.py:440 Setting up mealie.todo
2026-03-06 19:16:12.674 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new todo.mealie entity: todo.mealie_special_groceries
2026-03-06 19:16:12.674 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new todo.mealie entity: todo.mealie_freezer
2026-03-06 19:16:12.675 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new todo.mealie entity: todo.mealie_supermarket
2026-03-06 19:16:12.676 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded diagnostics from homeassistant.components.diagnostics
2026-03-06 19:16:12.677 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2026-03-06 19:16:12.679 INFO     MainThread asyncio:base_events.py:1661 &lt;Server sockets=(&lt;asyncio.TransportSocket fd=24, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 44201)&gt;,)&gt; is serving
2026-03-06 19:16:12.716 INFO     MainThread aiohttp.access:web_log.py:214 127.0.0.1 [06/Mar/2026:19:16:12 +0000] &quot;GET /api/diagnostics/config_entry/01J0BC4QM2YBRP6H5G933CETT7 HTTP/1.1&quot; 200 32203 &quot;-&quot; &quot;Python/3.13 aiohttp/3.13.3&quot;
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 42 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/mealie/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 91 passed in 4.46s =========================</pre>
