From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.airgradient: 0.9.2 -> 0.10.0
Date: Sat, 15 Aug 2026 10:05:06 +0000
Message-ID: <552926.c5301735664@nixpkgs.nixlore.dev>
In-Reply-To: <552926@nixpkgs.nixlore.dev>
References: <552926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552926#issuecomment-5301735664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552926`
Commit: `98d7089018854c12c06cd9dd0693df29650bce1f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airgradient

  :white_check_mark: 2 packages built:

- python313Packages.airgradient
- python314Packages.airgradient

---

tests.home-assistant-components.airgradient
<pre>ERROR tests/components/airgradient/test_number.py::test_exception_handling[exception1-An unknown error occurred while communicating with the Airgradient device: Something else happened] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_select.py::test_all_entities[indoor] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_select.py::test_all_entities[outdoor] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_select.py::test_setting_value - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_select.py::test_cloud_creates_no_number - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_select.py::test_exception_handling[exception0-An error occurred while communicating with the Airgradient device: Something happened] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_select.py::test_exception_handling[exception1-An unknown error occurred while communicating with the Airgradient device: Something else happened] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_sensor.py::test_all_entities[indoor] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_sensor.py::test_all_entities[outdoor] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_sensor.py::test_create_entities - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_sensor.py::test_connection_error - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_switch.py::test_all_entities - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_switch.py::test_setting_value - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_switch.py::test_cloud_creates_no_switch - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_switch.py::test_exception_handling[exception0-An error occurred while communicating with the Airgradient device: Something happened] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_switch.py::test_exception_handling[exception1-An unknown error occurred while communicating with the Airgradient device: Something else happened] - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_update.py::test_all_entities - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_update.py::test_update_mechanism - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
ERROR tests/components/airgradient/test_update.py::test_update_errors - AttributeError: type object &#x27;Measures&#x27; has no attribute &#x27;from_json&#x27;
=================== 2 passed, 2 warnings, 45 errors in 3.19s ===================</pre>
