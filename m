From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zwave-js-server-python: 0.69.0 -> 0.71.0
Date: Thu, 07 May 2026 16:46:11 +0000
Message-ID: <517143.c4399132056@nixpkgs.nixlore.dev>
In-Reply-To: <517143@nixpkgs.nixlore.dev>
References: <517143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517143#issuecomment-4399132056
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517143`
Commit: [`4501f7cd716ea98ba7ab9508660d0cb135a7ffe0`](https://github.com/NixOS/nixpkgs/commit/4501f7cd716ea98ba7ab9508660d0cb135a7ffe0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4501f7cd716ea98ba7ab9508660d0cb135a7ffe0..pull/517143/head))
Merge: [`5c42bb237361ed9b3ce3f413cffd0e02aab78abb`](https://github.com/NixOS/nixpkgs/commit/5c42bb237361ed9b3ce3f413cffd0e02aab78abb)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25509274457

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.zwave_js

  :white_check_mark: 4 packages built:

- python313Packages.zwave-js-server-python
- python313Packages.zwave-js-server-python.dist
- python314Packages.zwave-js-server-python
- python314Packages.zwave-js-server-python.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.zwave_js
<pre>=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/zwave_js/test_api.py::test_node_alerts - assert False
FAILED tests/components/zwave_js/test_api.py::test_firmware_upload_view[firmware_data0-expected_data0] - dataclasses.FrozenInstanceError: cannot assign to field &#x27;firmware_target&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_usb_discovery_migration - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_reconfigure_migrate_with_addon[form_data0-new_addon_options0-None-3245146787-False-2] - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_reconfigure_migrate_with_addon[form_data1-new_addon_options1-restore_server_version_side_effect1-5678-True-4] - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_addon_rf_region_migrate_network - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
============ 6 failed, 552 passed, 2 warnings in 121.91s (0:02:01) =============</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.zwave_js

  :white_check_mark: 4 packages built:

- python313Packages.zwave-js-server-python
- python313Packages.zwave-js-server-python.dist
- python314Packages.zwave-js-server-python
- python314Packages.zwave-js-server-python.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-components.zwave_js
<pre>=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/zwave_js/test_api.py::test_node_alerts - assert False
FAILED tests/components/zwave_js/test_api.py::test_firmware_upload_view[firmware_data0-expected_data0] - dataclasses.FrozenInstanceError: cannot assign to field &#x27;firmware_target&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_usb_discovery_migration - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_reconfigure_migrate_with_addon[form_data0-new_addon_options0-None-3245146787-False-2] - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_reconfigure_migrate_with_addon[form_data1-new_addon_options1-restore_server_version_side_effect1-5678-True-4] - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
FAILED tests/components/zwave_js/test_config_flow.py::test_addon_rf_region_migrate_network - dataclasses.FrozenInstanceError: cannot assign to field &#x27;home_id&#x27;
============= 6 failed, 552 passed, 2 warnings in 99.69s (0:01:39) =============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.zwave-js-server-python
- python313Packages.zwave-js-server-python.dist
- python314Packages.zwave-js-server-python
- python314Packages.zwave-js-server-python.dist
