From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-bsblan: don't depend on async-timeout, fix version metadata
Date: Mon, 20 Oct 2025 01:19:00 +0000
Message-ID: <453655.c3420189517@nixpkgs.nixlore.dev>
In-Reply-To: <453655@nixpkgs.nixlore.dev>
References: <453655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453655#issuecomment-3420189517
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453655`
Commit: [`fc11c525369f5c4c23d00ad18613b3f7a6f32d1c`](https://github.com/NixOS/nixpkgs/commit/fc11c525369f5c4c23d00ad18613b3f7a6f32d1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc11c525369f5c4c23d00ad18613b3f7a6f32d1c..pull/453655/head))
Merge: [`6a8679b37708912df5300ce432a173eecd795782`](https://github.com/NixOS/nixpkgs/commit/6a8679b37708912df5300ce432a173eecd795782)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18638958087

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.bsblan
- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python313Packages.python-bsblan
- python313Packages.python-bsblan.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- home-assistant-component-tests.bsblan
- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python313Packages.python-bsblan
- python313Packages.python-bsblan.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python313Packages.python-bsblan
- python313Packages.python-bsblan.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-bsblan
<pre>ERROR tests/test_bsblan.py::test_request_port - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_http_error404 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_unexpected_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_not_authorized_401_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_forbidden_403_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_device.py::test_device - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_set_dhw_time_program - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_prepare_dhw_time_program_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_info.py::test_info - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v1 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v3 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_with_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_prepare_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_temperature - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_hvac_mode - PermissionError: [Errno 1] Operation not permitted
======================== 63 passed, 26 errors in 3.41s =========================</pre>

python313Packages.python-bsblan
<pre>ERROR tests/test_bsblan.py::test_request_port - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_http_error404 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_unexpected_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_not_authorized_401_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_forbidden_403_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_device.py::test_device - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_set_dhw_time_program - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_prepare_dhw_time_program_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_info.py::test_info - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v1 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v3 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_with_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_prepare_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_temperature - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_hvac_mode - PermissionError: [Errno 1] Operation not permitted
======================== 63 passed, 26 errors in 3.20s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python313Packages.python-bsblan
- python313Packages.python-bsblan.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-bsblan
<pre>ERROR tests/test_bsblan.py::test_request_port - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_http_error404 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_unexpected_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_not_authorized_401_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_forbidden_403_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_device.py::test_device - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_set_dhw_time_program - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_prepare_dhw_time_program_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_info.py::test_info - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v1 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v3 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_with_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_prepare_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_temperature - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_hvac_mode - PermissionError: [Errno 1] Operation not permitted
======================== 63 passed, 26 errors in 1.39s =========================</pre>

python313Packages.python-bsblan
<pre>ERROR tests/test_bsblan.py::test_request_port - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_timeout - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_http_error404 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_unexpected_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_not_authorized_401_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_bsblan.py::test_forbidden_403_response - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_device.py::test_device - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_set_dhw_time_program - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_dhw_time_switch.py::test_prepare_dhw_time_program_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_info.py::test_info - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v1 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_api_data_v3 - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_context_manager - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_initialization.py::test_initialize_with_session - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_prepare_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_set_hotwater.py::test_set_hot_water_state - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_temperature - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_thermostat.py::test_change_hvac_mode - PermissionError: [Errno 1] Operation not permitted
======================== 63 passed, 26 errors in 1.31s =========================</pre>
