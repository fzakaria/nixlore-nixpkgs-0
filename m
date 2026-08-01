From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvicare: 2.60.2 -> 2.61.0
Date: Sat, 01 Aug 2026 17:32:24 +0000
Message-ID: <548139.c5152569380@nixpkgs.nixlore.dev>
In-Reply-To: <548139@nixpkgs.nixlore.dev>
References: <548139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548139#issuecomment-5152569380
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548139`
Commit: `77d397a551cfb53c55ed4f49e82e4f95f3b89f12`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.vicare

  :white_check_mark: 2 packages built:

- python313Packages.pyvicare
- python314Packages.pyvicare

---

tests.home-assistant-components.vicare
<pre>FAILED tests/components/vicare/test_climate.py::test_all_entities - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_climate.py::test_hvac_action_compressor_phase[heating-True-heating] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_climate.py::test_hvac_action_compressor_phase[cooling-True-cooling] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_climate.py::test_hvac_action_compressor_phase[off-False-idle] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_climate.py::test_hvac_action_compressor_phase[ready-False-idle] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_climate.py::test_hvac_action_compressor_phase[None-True-heating] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_climate.py::test_hvac_action_multi_compressor_cooling_takes_precedence - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_fan.py::test_all_entities - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_init.py::test_device_and_entity_migration - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_number.py::test_all_entities - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_select.py::test_all_entities - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_sensor.py::test_all_entities - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_water_heater.py::test_all_entities - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
FAILED tests/components/vicare/test_water_heater.py::test_dhw_active_state - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
ERROR tests/components/vicare/test_binary_sensor.py::test_binary_sensors[burner] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
ERROR tests/components/vicare/test_binary_sensor.py::test_binary_sensors[circulation_pump] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
ERROR tests/components/vicare/test_binary_sensor.py::test_binary_sensors[frost_protection] - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
ERROR tests/components/vicare/test_diagnostics.py::test_diagnostics - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
ERROR tests/components/vicare/test_diagnostics.py::test_diagnostics_with_offline_device - AttributeError: &#x27;MockViCareService&#x27; object has no attribute &#x27;device_id&#x27;
============= 16 failed, 40 passed, 2 warnings, 5 errors in 2.65s ==============</pre>
