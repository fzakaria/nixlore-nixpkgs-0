From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gardena-bluetooth: 1.6.0 -> 2.1.0
Date: Wed, 18 Mar 2026 10:08:11 +0000
Message-ID: <500790.c4081264188@nixpkgs.nixlore.dev>
In-Reply-To: <500790@nixpkgs.nixlore.dev>
References: <500790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500790#issuecomment-4081264188
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500790`
Commit: `36b54c7efd41723677bc816c8fe6911a70bedff5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.husqvarna_automower_ble

  :white_check_mark: 5 packages built:

- python313Packages.gardena-bluetooth
- python313Packages.gardena-bluetooth.dist
- python314Packages.gardena-bluetooth
- python314Packages.gardena-bluetooth.dist
- tests.home-assistant-component-tests.gardena_bluetooth

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.husqvarna_automower_ble
<pre>2026-03-18 10:07:37.773 ERROR    MainThread habluetooth.scanner:__init__.py:406 hci0 (00:00:00:00:00:01): Failed to force stop scanner: &#x27;NoneType&#x27; object has no attribute &#x27;send&#x27;
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded gardena_bluetooth from homeassistant.components.gardena_bluetooth
INFO:homeassistant.loader:Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
INFO:homeassistant.setup:Setting up bluetooth_adapters
INFO:homeassistant.loader:Loaded husqvarna_automower_ble from homeassistant.components.husqvarna_automower_ble
------------------------------ Captured log call -------------------------------
2026-03-18 10:07:37.795 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded gardena_bluetooth from homeassistant.components.gardena_bluetooth
2026-03-18 10:07:37.796 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2026-03-18 10:07:37.797 INFO     MainThread homeassistant.setup:setup.py:393 Setting up bluetooth_adapters
2026-03-18 10:07:37.799 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded husqvarna_automower_ble from homeassistant.components.husqvarna_automower_ble
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth[service_info1] - IndexError: list index out of range
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_incorrect_pin - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_unknown_error - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_not_paired - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_exception_probe - IndexError: list index out of range
========================= 5 failed, 35 passed in 3.52s =========================</pre>
