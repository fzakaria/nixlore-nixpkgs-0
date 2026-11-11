From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.velbus-aio: 2026.9.0 -> 2026.11.3
Date: Wed, 11 Nov 2026 09:56:42 +0000
Message-ID: <586644.c6792760830@nixpkgs.nixlore.dev>
In-Reply-To: <586644@nixpkgs.nixlore.dev>
References: <586644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586644#issuecomment-6792760830
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586644`
Commit: `42493efbb76ee0158fb897bb561d47f7bccb0016`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.velbus

  ✅ 2 packages built:

- python313Packages.velbus-aio
- python314Packages.velbus-aio

---

tests.home-assistant-components.velbus
<pre>2026-11-11 09:56:33.513 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new climate.velbus entity: climate.living_room_temperature
2026-11-11 09:56:33.514 INFO     MainThread homeassistant.setup:setup.py:393 Setting up cover
2026-11-11 09:56:33.515 INFO     MainThread homeassistant.components.cover:entity_platform.py:484 Setting up velbus.cover
2026-11-11 09:56:33.516 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new cover.velbus entity: cover.basement_covername
2026-11-11 09:56:33.517 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new cover.velbus entity: cover.basement_covernamenopos
2026-11-11 09:56:33.517 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-11-11 09:56:33.519 INFO     MainThread homeassistant.components.select:entity_platform.py:484 Setting up velbus.select
2026-11-11 09:56:33.519 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new select.velbus entity: select.kitchen_select
2026-11-11 09:56:33.520 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-11-11 09:56:33.520 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up velbus.sensor
2026-11-11 09:56:33.521 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter
2026-11-11 09:56:33.522 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2026-11-11 09:56:33.522 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.living_room_temperature
2026-11-11 09:56:33.523 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_sensornumber
2026-11-11 09:56:33.523 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_lightsensor
--------------------------- snapshot report summary ----------------------------
32 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/velbus/test_services.py::test_clear_cache - Failed: Description not found for placeholder `path` in component.velbus.ex...
========================= 78 passed, 1 error in 7.68s ==========================</pre>
