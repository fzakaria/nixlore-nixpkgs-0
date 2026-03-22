From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyintelliclima: init at 0.2.2
Date: Sun, 22 Mar 2026 23:34:15 +0000
Message-ID: <502340.c4107209679@nixpkgs.nixlore.dev>
In-Reply-To: <502340@nixpkgs.nixlore.dev>
References: <502340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502340#issuecomment-4107209679
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502340`
Commit: [`44e6fbdc0035cf0928bb2ffa5e23ebfc50b92bd1`](https://github.com/NixOS/nixpkgs/commit/44e6fbdc0035cf0928bb2ffa5e23ebfc50b92bd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44e6fbdc0035cf0928bb2ffa5e23ebfc50b92bd1..pull/502340/head))
Merge: [`1dae6f71b89cc15f274a50021ea8334570302361`](https://github.com/NixOS/nixpkgs/commit/1dae6f71b89cc15f274a50021ea8334570302361)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23415080957

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.intelliclima

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.intelliclima
<pre>FAILED tests/components/intelliclima/test_fan.py::test_fan_turn_on_defaulting_behavior_auto_preset - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_all_select_entities - AssertionError: State not found for select.test_vmc_fan_direction_mode
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[forward-1] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[reverse-2] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[alternate-3] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[sensor-4] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_when_off_defaults_speed_to_sleep - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_in_auto_mode_defaults_speed_to_sleep - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[forward] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[reverse] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[alternate] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[sensor] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_triggers_coordinator_refresh - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
ERROR tests/components/intelliclima/test_config_flow.py::test_user_flow - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAuthError-invalid_auth] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAPIError-cannot_connect] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[side_effect2-unknown] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_no_devices - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_already_configured - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
=================== 21 failed, 2 warnings, 6 errors in 4.32s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.intelliclima

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.intelliclima
<pre>FAILED tests/components/intelliclima/test_fan.py::test_fan_turn_on_defaulting_behavior_auto_preset - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_all_select_entities - AssertionError: State not found for select.test_vmc_fan_direction_mode
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[forward-1] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[reverse-2] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[alternate-3] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_keeps_current_speed[sensor-4] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_when_off_defaults_speed_to_sleep - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_in_auto_mode_defaults_speed_to_sleep - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[forward] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[reverse] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[alternate] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_does_not_call_turn_off[sensor] - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
FAILED tests/components/intelliclima/test_select.py::test_select_option_triggers_coordinator_refresh - AttributeError: type object &#x27;FanSpeed&#x27; has no attribute &#x27;auto&#x27;
ERROR tests/components/intelliclima/test_config_flow.py::test_user_flow - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAuthError-invalid_auth] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAPIError-cannot_connect] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[side_effect2-unknown] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_no_devices - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_already_configured - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
=================== 21 failed, 2 warnings, 6 errors in 3.90s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist
