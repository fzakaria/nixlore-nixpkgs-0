From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynordpool: 0.3.2 -> 0.4.0
Date: Thu, 16 Apr 2026 16:16:46 +0000
Message-ID: <510635.c4261618407@nixpkgs.nixlore.dev>
In-Reply-To: <510635@nixpkgs.nixlore.dev>
References: <510635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510635#issuecomment-4261618407
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510635`
Commit: `9ff51a22daddd97abdfd4bf98cc0be1c1472230c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.nordpool

  :white_check_mark: 4 packages built:

- python313Packages.pynordpool
- python313Packages.pynordpool.dist
- python314Packages.pynordpool
- python314Packages.pynordpool.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.nordpool
<pre>101 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/nordpool/test_coordinator.py::test_coordinator - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/nordpool/test_diagnostics.py::test_diagnostics - AssertionError
FAILED tests/components/nordpool/test_init.py::test_unload_entry - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/nordpool/test_init.py::test_reconfigure_cleans_up_device - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/nordpool/test_sensor.py::test_sensor - assert []
FAILED tests/components/nordpool/test_sensor.py::test_sensor_current_price_is_0 - assert None is not None
FAILED tests/components/nordpool/test_sensor.py::test_sensor_no_next_price - assert None is not None
FAILED tests/components/nordpool/test_sensor.py::test_sensor_no_previous_price - assert None is not None
FAILED tests/components/nordpool/test_sensor.py::test_sensor_empty_response - assert None is not None
FAILED tests/components/nordpool/test_services.py::test_service_call - homeassistant.exceptions.ServiceValidationError: Config entry Mock Title fo...
FAILED tests/components/nordpool/test_services.py::test_service_call_failures[NordPoolAuthenticationError-authentication_error] - AssertionError: assert &#x27;service_conf...ry_not_loaded&#x27; == &#x27;authentication_er...
FAILED tests/components/nordpool/test_services.py::test_service_call_failures[NordPoolError-connection_error] - AssertionError: assert &#x27;service_conf...ry_not_loaded&#x27; == &#x27;connection_error&#x27;
FAILED tests/components/nordpool/test_services.py::test_service_call_failures[TimeoutError-connection_error] - AssertionError: assert &#x27;service_conf...ry_not_loaded&#x27; == &#x27;connection_error&#x27;
FAILED tests/components/nordpool/test_services.py::test_empty_response_returns_empty_list - homeassistant.exceptions.ServiceValidationError: Config entry Mock Title fo...
FAILED tests/components/nordpool/test_services.py::test_service_call_for_price_indices - homeassistant.exceptions.ServiceValidationError: Config entry Mock Title fo...
================== 15 failed, 16 passed, 2 warnings in 1.33s ===================</pre>
