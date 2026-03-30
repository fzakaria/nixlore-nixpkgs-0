From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imeon-inverter-api: 0.4.0 -> 0.4.1
Date: Mon, 30 Mar 2026 04:48:23 +0000
Message-ID: <446018.c4152151512@nixpkgs.nixlore.dev>
In-Reply-To: <446018@nixpkgs.nixlore.dev>
References: <446018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446018#issuecomment-4152151512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446018`
Commit: `f0bc1c160f77762484752c26112e63c09c1a6480`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.imeon_inverter

  :white_check_mark: 5 packages built:

- nixpkgs-manual
- python313Packages.imeon-inverter-api
- python313Packages.imeon-inverter-api.dist
- python314Packages.imeon-inverter-api
- python314Packages.imeon-inverter-api.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.imeon_inverter
<pre>110 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/imeon_inverter/test_config_flow.py::test_form_valid - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_form_invalid_auth - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_form_exception[TimeoutError-cannot_connect] - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_form_exception[error1-invalid_host] - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_form_exception[error2-invalid_route] - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_form_exception[ValueError-unknown] - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_manual_setup_already_exists - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_get_serial_timeout - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_config_flow.py::test_ssdp - TypeError: missing a required argument: &#x27;session&#x27;
FAILED tests/components/imeon_inverter/test_select.py::test_selects - assert []
FAILED tests/components/imeon_inverter/test_select.py::test_select_mode - homeassistant.exceptions.ServiceNotFound: Action select.select_option not f...
FAILED tests/components/imeon_inverter/test_sensor.py::test_sensors - assert []
FAILED tests/components/imeon_inverter/test_sensor.py::test_sensor_unavailable_on_update_error[TimeoutError] - assert None
FAILED tests/components/imeon_inverter/test_sensor.py::test_sensor_unavailable_on_update_error[ClientError] - assert None
FAILED tests/components/imeon_inverter/test_sensor.py::test_sensor_unavailable_on_update_error[ValueError] - assert None
=================== 15 failed, 2 passed, 2 warnings in 3.02s ===================</pre>
