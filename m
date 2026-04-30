From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomeconnect: 0.34.0 -> 0.36.0
Date: Thu, 30 Apr 2026 07:24:16 +0000
Message-ID: <514143.c4350472429@nixpkgs.nixlore.dev>
In-Reply-To: <514143@nixpkgs.nixlore.dev>
References: <514143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514143#issuecomment-4350472429
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514143`
Commit: `fb4306376b190fe09b4ce776a38db0f415577ac9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.home_connect

  :white_check_mark: 4 packages built:

- python313Packages.aiohomeconnect
- python313Packages.aiohomeconnect.dist
- python314Packages.aiohomeconnect
- python314Packages.aiohomeconnect.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.home_connect
<pre>FAILED tests/components/home_connect/test_fan.py::test_added_entity_automatically[AirConditioner] - AssertionError: assert None
ERROR tests/components/home_connect/test_fan.py::test_paired_depaired_devices_flow[AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_connected_devices[AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_fan_entity_availability[AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_speed_percentage_functionality[None-set_selected_program_options_side_effect0-set_active_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_speed_percentage_functionality[set_active_program_options_side_effect1-None-set_selected_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_set_speed_raises_home_assistant_error_on_api_errors - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[None-expected_fan_modes0-None-set_selected_program_options_side_effect0-set_active_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[None-expected_fan_modes0-set_active_program_options_side_effect1-None-set_selected_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[allowed_values1-expected_fan_modes1-None-set_selected_program_options_side_effect0-set_active_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[allowed_values1-expected_fan_modes1-set_active_program_options_side_effect1-None-set_selected_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[allowed_values2-expected_fan_modes2-None-set_selected_program_options_side_effect0-set_active_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[allowed_values2-expected_fan_modes2-set_active_program_options_side_effect1-None-set_selected_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[allowed_values3-expected_fan_modes3-None-set_selected_program_options_side_effect0-set_active_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_preset_mode_functionality[allowed_values3-expected_fan_modes3-set_active_program_options_side_effect1-None-set_selected_program_option-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_set_preset_mode_raises_home_assistant_error_on_api_errors - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_supported_features[HeatingVentilationAirConditioning.AirConditioner.Option.FanSpeedMode-8-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_supported_features[HeatingVentilationAirConditioning.AirConditioner.Option.FanSpeedPercentage-1-AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
ERROR tests/components/home_connect/test_fan.py::test_added_entity_automatically[AirConditioner] - AttributeError: type object &#x27;EventKey&#x27; has no attribute &#x27;HEATING_VENTILATIO...
============ 41 failed, 268 passed, 2 warnings, 18 errors in 18.71s ============</pre>
