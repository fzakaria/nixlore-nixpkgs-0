From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bleak: cleanup, adopt
Date: Wed, 06 May 2026 12:24:20 +0000
Message-ID: <517078.c4387891598@nixpkgs.nixlore.dev>
In-Reply-To: <517078@nixpkgs.nixlore.dev>
References: <517078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517078#issuecomment-4387891598
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517078 -p home-assistant.tests.components.bluetooth`
Commit: [`6e3f3a1062c828ec6608e009018cdbff396296a9`](https://github.com/NixOS/nixpkgs/commit/6e3f3a1062c828ec6608e009018cdbff396296a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e3f3a1062c828ec6608e009018cdbff396296a9..pull/517078/head))
Merge: [`d738b0b1363577164eb624549b5af1a0d5605a14`](https://github.com/NixOS/nixpkgs/commit/d738b0b1363577164eb624549b5af1a0d5605a14)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25434827824

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant.tests.components.bluetooth

---

Error logs: `x86_64-linux`

home-assistant.tests.components.bluetooth
<pre>tests/components/bluetooth/test_advertisement_tracker.py: 7 warnings
tests/components/bluetooth/test_base_scanner.py: 6 warnings
tests/components/bluetooth/test_manager.py: 3 warnings
  /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/events.py:94: DeprecationWarning: the &#x27;adapter&#x27; keyword argument is deprecated, use the &#x27;bluez&#x27; kwarg instead with {&#x27;adapter&#x27;: &#x27;&lt;adapter_name&gt;&#x27;}
    self._context.run(self._callback, *self._args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/bluetooth/test_models.py::test_wrapped_bleak_client_local_adapter_only - TypeError: BleakClientBlueZDBus.__init__() missing 1 required keyword-only ...
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_adapter_change_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_shorter_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_increasing_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_init.py::test_register_callback_survives_reload - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_init.py::test_process_advertisements_bail_on_good_advertisement - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_init.py::test_process_advertisements_ignore_bad_advertisement - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_manager.py::test_set_fallback_interval_small - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_manager.py::test_set_fallback_interval_big - homeassistant.data_entry_flow.UnknownHandler
====== 1 failed, 233 passed, 1 skipped, 193 warnings, 10 errors in 20.02s ======</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant.tests.components.bluetooth

---

Error logs: `aarch64-linux`

home-assistant.tests.components.bluetooth
<pre>tests/components/bluetooth/test_usage.py: 1 warning
tests/components/bluetooth/test_websocket_api.py: 11 warnings
tests/components/bluetooth/test_wrappers.py: 5 warnings
  /build/source/homeassistant/components/bluetooth/__init__.py:406: DeprecationWarning: the &#x27;adapter&#x27; keyword argument is deprecated, use the &#x27;bluez&#x27; kwarg instead with {&#x27;adapter&#x27;: &#x27;&lt;adapter_name&gt;&#x27;}
    await scanner.async_start()

tests/components/bluetooth/test_advertisement_tracker.py: 7 warnings
tests/components/bluetooth/test_base_scanner.py: 6 warnings
tests/components/bluetooth/test_manager.py: 3 warnings
  /nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/asyncio/events.py:94: DeprecationWarning: the &#x27;adapter&#x27; keyword argument is deprecated, use the &#x27;bluez&#x27; kwarg instead with {&#x27;adapter&#x27;: &#x27;&lt;adapter_name&gt;&#x27;}
    self._context.run(self._callback, *self._args)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/bluetooth/test_models.py::test_wrapped_bleak_client_local_adapter_only - TypeError: BleakClientBlueZDBus.__init__() missing 1 required keyword-only ...
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_init.py::test_process_advertisements_bail_on_good_advertisement - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_manager.py::test_set_fallback_interval_big - homeassistant.data_entry_flow.UnknownHandler
====== 1 failed, 233 passed, 1 skipped, 193 warnings, 4 errors in 12.73s =======</pre>
