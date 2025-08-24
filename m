From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.airos: 0.2.11 -> 0.4.3
Date: Sun, 24 Aug 2025 08:56:22 +0000
Message-ID: <433760.c3217953521@nixpkgs.nixlore.dev>
In-Reply-To: <433760@nixpkgs.nixlore.dev>
References: <433760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433760#issuecomment-3217953521
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433760`
Commit: `9684abcbf064695b91ffff24949e4fafe4ebcae8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.airos

  :white_check_mark: 2 packages built:

- python313Packages.airos
- python313Packages.airos.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.airos
<pre>
tests/components/airos/conftest.py:19: InvalidFieldValue
--------------------------- snapshot report summary ----------------------------
19 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
ERROR tests/components/airos/test_config_flow.py::test_form_creates_entry - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_config_flow.py::test_form_duplicate_entry - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_config_flow.py::test_form_exception_handling[AirOSConnectionAuthenticationError-invalid_auth] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_config_flow.py::test_form_exception_handling[AirOSDeviceConnectionError-cannot_connect] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_config_flow.py::test_form_exception_handling[AirOSKeyDataMissingError-key_data_missing] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_config_flow.py::test_form_exception_handling[Exception-unknown] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_diagnostics.py::test_diagnostics - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_sensor.py::test_all_entities - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_sensor.py::test_sensor_update_exception_handling[AirOSConnectionAuthenticationError] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_sensor.py::test_sensor_update_exception_handling[TimeoutError] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_sensor.py::test_sensor_update_exception_handling[AirOSDeviceConnectionError] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
ERROR tests/components/airos/test_sensor.py::test_sensor_update_exception_handling[AirOSDataMissingError] - mashumaro.exceptions.InvalidFieldValue: Field "derived" of type Derived in ...
============================== 12 errors in 0.47s ==============================</pre>
