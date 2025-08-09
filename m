From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.airos: init at 0.2.4
Date: Sat, 09 Aug 2025 16:58:01 +0000
Message-ID: <432304.c3171920565@nixpkgs.nixlore.dev>
In-Reply-To: <432304@nixpkgs.nixlore.dev>
References: <432304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432304#issuecomment-3171920565
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 432304`
Commit: `56f8c7ac4906ff9a15d29b2bfa8a116ffb8fcf28`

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
============================== 12 errors in 0.53s ==============================</pre>
