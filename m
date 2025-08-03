From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.xiaomi-ble: 1.1.0 -> 1.2.0
Date: Sun, 03 Aug 2025 11:11:15 +0000
Message-ID: <430589.c3148347362@nixpkgs.nixlore.dev>
In-Reply-To: <430589@nixpkgs.nixlore.dev>
References: <430589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430589#issuecomment-3148347362
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430589`
Commit: `f33d8a0d1dab27907132fcca0d04ef68d8ad1a27`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.xiaomi_ble

  :white_check_mark: 4 packages built:

- python312Packages.xiaomi-ble
- python312Packages.xiaomi-ble.dist
- python313Packages.xiaomi-ble
- python313Packages.xiaomi-ble.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.xiaomi_ble
<pre>2025-08-03 11:10:37.772 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2025-08-03 11:10:37.772 INFO     MainThread homeassistant.setup:setup.py:393 Setting up bluetooth_adapters
2025-08-03 11:10:37.772 INFO     MainThread homeassistant.setup:setup.py:393 Setting up xiaomi_ble
2025-08-03 11:10:37.773 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded binary_sensor from homeassistant.components.binary_sensor
2025-08-03 11:10:37.773 INFO     MainThread homeassistant.setup:setup.py:393 Setting up binary_sensor
2025-08-03 11:10:37.773 INFO     MainThread homeassistant.components.binary_sensor:entity_platform.py:367 Setting up xiaomi_ble.binary_sensor
2025-08-03 11:10:37.773 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded sensor from homeassistant.components.sensor
2025-08-03 11:10:37.773 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2025-08-03 11:10:37.773 INFO     MainThread homeassistant.components.sensor:entity_platform.py:367 Setting up xiaomi_ble.sensor
2025-08-03 11:10:37.773 INFO     SyncWorker_1 homeassistant.loader:loader.py:774 Loaded event from homeassistant.components.event
2025-08-03 11:10:37.774 INFO     MainThread homeassistant.setup:setup.py:393 Setting up event
2025-08-03 11:10:37.774 INFO     MainThread homeassistant.components.event:entity_platform.py:367 Setting up xiaomi_ble.event
2025-08-03 11:10:37.774 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.xiaomi_ble entity: sensor.mi_body_composition_scale_b5dc_weight_non_stabilized
2025-08-03 11:10:37.774 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.xiaomi_ble entity: sensor.mi_body_composition_scale_b5dc_weight
2025-08-03 11:10:37.774 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.xiaomi_ble entity: sensor.mi_body_composition_scale_b5dc_impedance
2025-08-03 11:10:37.774 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.xiaomi_ble entity: sensor.mi_body_composition_scale_b5dc_signal_strength
=========================== short test summary info ============================
FAILED tests/components/xiaomi_ble/test_sensor.py::test_miscale_v1_uuid - AssertionError: assert 'Mi Smart Sca...on-stabilized' == 'Mi Smart Sca...on...
FAILED tests/components/xiaomi_ble/test_sensor.py::test_miscale_v2_uuid - AssertionError: assert 'Mi Body Comp...on-stabilized' == 'Mi Body Comp...on...
========================= 2 failed, 90 passed in 1.70s =========================</pre>
