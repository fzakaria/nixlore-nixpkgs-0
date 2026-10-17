From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.syrupy_6: drop
Date: Sat, 17 Oct 2026 02:34:58 +0000
Message-ID: <575084.c6228569154@nixpkgs.nixlore.dev>
In-Reply-To: <575084@nixpkgs.nixlore.dev>
References: <575084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575084#issuecomment-6228569154
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575084`
Commit: `715a36e5cd5996224c3172cedb58c091b7f64df4`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.syrupy_6
- python314Packages.syrupy_6

  ❌ 4 packages failed to build:

- python313Packages.fumis
- python314Packages.fumis
- tests.home-assistant-components.brother
- tests.home-assistant-components.fumis

  ✅ 48 packages built:

- python313Packages.brother
- python313Packages.energyzero
- python313Packages.aioimmich
- python313Packages.aiolibrenms
- python313Packages.imgw-pib
- python313Packages.nextdns
- python313Packages.powerfox
- python313Packages.ical
- python313Packages.gcal-sync
- python313Packages.aioautomower
- python313Packages.pyrainbird
- python313Packages.python-hotspring
- python313Packages.radios
- python313Packages.renault-api
- python314Packages.brother
- python314Packages.aioimmich
- python314Packages.aiolibrenms
- python314Packages.energyzero
- python314Packages.aioautomower
- python314Packages.imgw-pib
- python314Packages.nextdns
- python314Packages.powerfox
- python314Packages.gcal-sync
- python314Packages.ical
- python314Packages.python-hotspring
- python314Packages.pyrainbird
- python314Packages.renault-api
- python314Packages.radios
- tests.home-assistant-components.energyzero
- tests.home-assistant-components.hotspring
- tests.home-assistant-components.husqvarna_automower
- tests.home-assistant-components.imgw_pib
- tests.home-assistant-components.google
- tests.home-assistant-components.immich
- tests.home-assistant-components.librenms
- tests.home-assistant-components.local_calendar
- python313Packages.env-canada
- tests.home-assistant-components.local_todo
- tests.home-assistant-components.nextdns
- tests.home-assistant-components.powerfox
- tests.home-assistant-components.powerfox_local
- tests.home-assistant-components.radio_browser
- tests.home-assistant-components.remote_calendar
- tests.home-assistant-components.rainbird
- tests.home-assistant-components.renault
- python314Packages.env-canada
- tests.home-assistant-components.onboarding
- tests.home-assistant-components.environment_canada

---

Error logs: `x86_64-linux`

python313Packages.fumis
<pre>configfile: pyproject.toml
plugins: asyncio-1.4.0, cov-stub-1.0.0, syrupy-6.0.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 93 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/cli/test_cli.py ____________________
ImportError while importing test module &#x27;/build/source/tests/cli/test_cli.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/cli/test_cli.py:11: in &lt;module&gt;
    import click
E   ModuleNotFoundError: No module named &#x27;click&#x27;
=========================== short test summary info ============================
ERROR tests/cli/test_cli.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.29s ===============================</pre>

python314Packages.fumis
<pre>configfile: pyproject.toml
plugins: asyncio-1.4.0, cov-stub-1.0.0, syrupy-6.0.0
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 93 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/cli/test_cli.py ____________________
ImportError while importing test module &#x27;/build/source/tests/cli/test_cli.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/cli/test_cli.py:11: in &lt;module&gt;
    import click
E   ModuleNotFoundError: No module named &#x27;click&#x27;
=========================== short test summary info ============================
ERROR tests/cli/test_cli.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.32s ===============================</pre>

tests.home-assistant-components.brother
<pre>2026-10-17 02:34:17.802 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_yellow_drum_pages
2026-10-17 02:34:17.803 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_belt_unit_life
2026-10-17 02:34:17.803 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_fuser_life
2026-10-17 02:34:17.803 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_pf_kit_1_life
2026-10-17 02:34:17.804 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_black_toner
2026-10-17 02:34:17.804 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_cyan_toner
2026-10-17 02:34:17.804 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_magenta_toner
2026-10-17 02:34:17.805 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_yellow_toner
2026-10-17 02:34:17.805 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_ink_capture_box_life
2026-10-17 02:34:17.806 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.brother entity: sensor.hl_l2340dw_uptime
--------------------------- snapshot report summary ----------------------------
3 snapshots failed. 29 snapshots passed. 86 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/brother/test_binary_sensor.py::test_binary_sensors - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/brother/test_binary_sensor.py::test_binary_sensors_ink - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/brother/test_binary_sensor.py::test_binary_sensors_disabled_by_default[binary_sensor.hl_l2340dw_output_tray_near_full] - assert None
FAILED tests/components/brother/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
======================== 4 failed, 45 passed in 15.16s =========================</pre>
