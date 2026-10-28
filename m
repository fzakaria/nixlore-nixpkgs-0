From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiothreads: 1.1.1 -> 1.1.4, python3Packages.aiomisc: 18.0.28 -> 18.0.37
Date: Wed, 28 Oct 2026 15:23:14 +0000
Message-ID: <578359.c6473043852@nixpkgs.nixlore.dev>
In-Reply-To: <578359@nixpkgs.nixlore.dev>
References: <578359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578359#issuecomment-6473043852
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578359`
Commit: `d87ee9bdcdda7806f2beb7148af4e92698cecc8b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.velbus

  ✅ 33 packages built:

- calendar-cli
- gtg
- python313Packages.aiofile
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiothreads
- python313Packages.caio
- prefect
- open-web-calendar
- errands
- home-assistant-custom-components.ha_mcp_tools
- python313Packages.niquests
- python313Packages.urllib3-future
- python313Packages.py-key-value-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiothreads
- python314Packages.caio
- python314Packages.caldav
- python314Packages.niquests
- python313Packages.velbus-aio
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.urllib3-future
- python314Packages.velbus-aio
- python314Packages.prefect
- python313Packages.pydocket
- python313Packages.prefect
- python313Packages.caldav
- tests.home-assistant-components.caldav
- tests.home-assistant-components.litterrobot
- music-assistant

---

tests.home-assistant-components.velbus
<pre>2026-10-28 15:12:45.098 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new climate.velbus entity: climate.living_room_temperature
2026-10-28 15:12:45.104 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-10-28 15:12:45.111 INFO     MainThread homeassistant.components.select:entity_platform.py:484 Setting up velbus.select
2026-10-28 15:12:45.117 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new select.velbus entity: select.kitchen_select
2026-10-28 15:12:45.122 INFO     MainThread homeassistant.setup:setup.py:393 Setting up light
2026-10-28 15:12:45.134 INFO     MainThread homeassistant.components.light:entity_platform.py:484 Setting up velbus.light
2026-10-28 15:12:45.137 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new light.velbus entity: light.dimmer_full_name_dimmer
2026-10-28 15:12:45.142 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new light.velbus entity: light.bedroom_kid_1_led_buttonon
2026-10-28 15:12:45.146 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-10-28 15:12:45.147 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up velbus.sensor
2026-10-28 15:12:45.154 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter
2026-10-28 15:12:45.156 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2026-10-28 15:12:45.161 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.living_room_temperature
2026-10-28 15:12:45.162 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_sensornumber
2026-10-28 15:12:45.167 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_lightsensor
--------------------------- snapshot report summary ----------------------------
32 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/velbus/test_services.py::test_clear_cache - Failed: Description not found for placeholder `path` in component.velbus.ex...
==================== 78 passed, 1 error in 60.19s (0:01:00) ====================</pre>
