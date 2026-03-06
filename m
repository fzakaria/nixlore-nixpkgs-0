From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiounifi: 88 -> 89
Date: Fri, 06 Mar 2026 20:38:55 +0000
Message-ID: <497338.c4014010045@nixpkgs.nixlore.dev>
In-Reply-To: <497338@nixpkgs.nixlore.dev>
References: <497338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497338#issuecomment-4014010045
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497338`
Commit: `16652af78484db88a2b8a93fee89c0bc0ed47766`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.unifi

  :white_check_mark: 4 packages built:

- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python314Packages.aiounifi
- python314Packages.aiounifi.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.unifi
<pre>2026-03-06 20:38:46.701 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-03-06 20:38:46.702 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up unifi.update
2026-03-06 20:38:46.703 INFO     MainThread homeassistant.setup:setup.py:393 Setting up button
2026-03-06 20:38:46.704 INFO     MainThread homeassistant.components.button:entity_platform.py:440 Setting up unifi.button
2026-03-06 20:38:46.704 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2026-03-06 20:38:46.704 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2026-03-06 20:38:46.706 INFO     MainThread homeassistant.setup:setup.py:393 Setting up image
2026-03-06 20:38:46.706 INFO     MainThread homeassistant.components.image:entity_platform.py:440 Setting up unifi.image
2026-03-06 20:38:46.707 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new device_tracker.unifi entity: device_tracker.mock_name
2026-03-06 20:38:46.708 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.unifi entity: sensor.mock_name_clients
2026-03-06 20:38:46.708 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.unifi entity: sensor.mock_name_uptime
2026-03-06 20:38:46.708 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.unifi entity: sensor.mock_name_state
2026-03-06 20:38:46.708 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new update.unifi entity: update.mock_name
2026-03-06 20:38:46.709 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new button.unifi entity: button.mock_name_restart
--------------------------- snapshot report summary ----------------------------
137 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/unifi/test_sensor.py::test_wan_monitor_latency[cloudflare_wan-30-80-2-device_payload0] - assert 5 == 6
FAILED tests/components/unifi/test_sensor.py::test_wan_monitor_latency_with_no_uptime[device_payload0] - assert 5 == 6
======================== 2 failed, 146 passed in 7.66s =========================</pre>
