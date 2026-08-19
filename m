From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.py-key-value-aio: 0.3.0 -> 0.4.5
Date: Wed, 19 Aug 2026 15:03:10 +0000
Message-ID: <553746.c5343990499@nixpkgs.nixlore.dev>
In-Reply-To: <553746@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746#issuecomment-5343990499
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553746`
Commit: `2b5081ebc8828b8d0874d46f65124aca1cb2b39d`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- calendar-cli
- errands
- gtg
- open-web-calendar
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.niquests
- python313Packages.urllib3-future
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.niquests
- python314Packages.urllib3-future
- tests.home-assistant-components.caldav

  :white_check_mark: 22 packages built:

- ha-mcp
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- prefect
- python313Packages.aiofile
- python313Packages.fastmcp
- python313Packages.prefect
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.fastmcp
- python314Packages.prefect
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.velbus-aio
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.velbus

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- calendar-cli
- errands
- gtg
- music-assistant
- open-web-calendar
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.niquests
- python313Packages.urllib3-future
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.niquests
- python314Packages.urllib3-future
- tests.home-assistant-components.caldav

  :white_check_mark: 21 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- prefect
- python313Packages.aiofile
- python313Packages.fastmcp
- python313Packages.prefect
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.pylitterbot
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.fastmcp
- python314Packages.prefect
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.velbus-aio
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.velbus

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.pylitterbot
- python314Packages.pylitterbot

  :white_check_mark: 17 packages built:

- ha-mcp
- mcp-nixos
- oterm
- pdf-mcp
- prefect
- python313Packages.aiofile
- python313Packages.fastmcp
- python313Packages.prefect
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.fastmcp
- python314Packages.prefect
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.velbus-aio

---

python313Packages.urllib3-future
<pre>collecting 1515 items
collecting 2182 items / 1 error
collected 3235 items / 1 error / 18 deselected / 3217 selected

==================================== ERRORS ====================================
__ ERROR collecting test/with_dummyserver/asynchronous/test_connectionpool.py __
test/with_dummyserver/asynchronous/test_connectionpool.py:18: in &lt;module&gt;
    import aiofile
/nix/store/hdcyqkbyikik2d6alramq4h3sk2413i5-python3.13-aiofile-3.9.0/lib/python3.13/site-packages/aiofile/__init__.py:6: in &lt;module&gt;
    from .version import (
/nix/store/hdcyqkbyikik2d6alramq4h3sk2413i5-python3.13-aiofile-3.9.0/lib/python3.13/site-packages/aiofile/version.py:11: in &lt;module&gt;
    project_home = package_metadata[&quot;Home-page&quot;]
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/lib/python3.13/importlib/metadata/_adapters.py:60: in __getitem__
    _warn()
E   DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
=========================== short test summary info ============================
ERROR test/with_dummyserver/asynchronous/test_connectionpool.py - DeprecationWarning: Implicit None on return values is deprecated and will r...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 1.59s ========================</pre>

python314Packages.urllib3-future
<pre>collecting 2161 items / 1 error
collecting 3127 items / 1 error
collected 3235 items / 1 error / 18 deselected / 3217 selected

==================================== ERRORS ====================================
__ ERROR collecting test/with_dummyserver/asynchronous/test_connectionpool.py __
test/with_dummyserver/asynchronous/test_connectionpool.py:18: in &lt;module&gt;
    import aiofile
/nix/store/dk831shc2i0nx2jjr3zl00rkb80mx8l7-python3.14-aiofile-3.9.0/lib/python3.14/site-packages/aiofile/__init__.py:6: in &lt;module&gt;
    from .version import (
/nix/store/dk831shc2i0nx2jjr3zl00rkb80mx8l7-python3.14-aiofile-3.9.0/lib/python3.14/site-packages/aiofile/version.py:11: in &lt;module&gt;
    project_home = package_metadata[&quot;Home-page&quot;]
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/importlib/metadata/_adapters.py:60: in __getitem__
    _warn()
E   DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
=========================== short test summary info ============================
ERROR test/with_dummyserver/asynchronous/test_connectionpool.py - DeprecationWarning: Implicit None on return values is deprecated and will r...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 1.63s ========================</pre>

---

Error logs: `aarch64-linux`

music-assistant
<pre>  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    beat_this_model.model = torch.ao.quantization.quantize_dynamic(  # type: ignore[no-untyped-call]

tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid
  /nix/store/c15xhd1avq66j3r5pzq80s4b84j0cy0g-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/ao/quantization/quantize.py:570: DeprecationWarning: torch.ao.quantization is deprecated and will be removed in 2.10.
  For migrations of users:
  1. Eager mode quantization (torch.ao.quantization.quantize, torch.ao.quantization.quantize_dynamic), please migrate to use torchao eager mode quantize_ API instead
  2. FX graph mode quantization (torch.ao.quantization.quantize_fx.prepare_fx,torch.ao.quantization.quantize_fx.convert_fx, please migrate to use torchao pt2e quantization API instead (prepare_pt2e, convert_pt2e)
  3. pt2e quantization has been migrated to torchao (https://github.com/pytorch/ao/tree/main/torchao/quantization/pt2e)
  see https://github.com/pytorch/ao/issues/2259 for more details
    convert(model, mapping, inplace=True)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
47 snapshots passed.
=========================== short test summary info ============================
ERROR tests/providers/smart_fades/test_provider.py::test_digital_silence_yields_finite_spectral_centroid - RuntimeError: failed to initialize QNNPACK
= 3216 passed, 7 skipped, 6 deselected, 3 warnings, 1 error in 231.06s (0:03:51) =</pre>

python313Packages.urllib3-future
<pre>plugins: asyncio-1.4.0, rerunfailures-16.4, timeout-2.4.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 3235 items / 1 error / 18 deselected / 3217 selected

==================================== ERRORS ====================================
__ ERROR collecting test/with_dummyserver/asynchronous/test_connectionpool.py __
test/with_dummyserver/asynchronous/test_connectionpool.py:18: in &lt;module&gt;
    import aiofile
/nix/store/02cvgslf9s4pl99646s35h3yh39xr113-python3.13-aiofile-3.9.0/lib/python3.13/site-packages/aiofile/__init__.py:6: in &lt;module&gt;
    from .version import (
/nix/store/02cvgslf9s4pl99646s35h3yh39xr113-python3.13-aiofile-3.9.0/lib/python3.13/site-packages/aiofile/version.py:11: in &lt;module&gt;
    project_home = package_metadata[&quot;Home-page&quot;]
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/zbmvgni6v5zb58mad6j14zga05wx5k57-python3-3.13.15/lib/python3.13/importlib/metadata/_adapters.py:60: in __getitem__
    _warn()
E   DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
=========================== short test summary info ============================
ERROR test/with_dummyserver/asynchronous/test_connectionpool.py - DeprecationWarning: Implicit None on return values is deprecated and will r...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 3.19s ========================</pre>

python314Packages.urllib3-future
<pre>plugins: asyncio-1.4.0, rerunfailures-16.4, timeout-2.4.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collected 3235 items / 1 error / 18 deselected / 3217 selected

==================================== ERRORS ====================================
__ ERROR collecting test/with_dummyserver/asynchronous/test_connectionpool.py __
test/with_dummyserver/asynchronous/test_connectionpool.py:18: in &lt;module&gt;
    import aiofile
/nix/store/fy02jn8xlix7kfc8lyhnzlrjx9yp5vrb-python3.14-aiofile-3.9.0/lib/python3.14/site-packages/aiofile/__init__.py:6: in &lt;module&gt;
    from .version import (
/nix/store/fy02jn8xlix7kfc8lyhnzlrjx9yp5vrb-python3.14-aiofile-3.9.0/lib/python3.14/site-packages/aiofile/version.py:11: in &lt;module&gt;
    project_home = package_metadata[&quot;Home-page&quot;]
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/3inr3nxzqarhb9rh1z7s2s20j8c0395h-python3-3.14.7/lib/python3.14/importlib/metadata/_adapters.py:60: in __getitem__
    _warn()
E   DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
=========================== short test summary info ============================
ERROR test/with_dummyserver/asynchronous/test_connectionpool.py - DeprecationWarning: Implicit None on return values is deprecated and will r...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 18 deselected, 1 error in 3.80s ========================</pre>

---

python313Packages.pylitterbot
<pre>tests/test_litterrobot.py::test_property_type_pairwise[cycle_type-LitterRobot4-LitterRobot5] PASSED [ 15%]
tests/test_litterrobot.py::test_property_type_pairwise[cycles_after_drawer_full-LitterRobot3-LitterRobot4] PASSED [ 15%]
tests/test_litterrobot.py::test_property_type_pairwise[cycles_after_drawer_full-LitterRobot3-LitterRobot5] PASSED [ 15%]
tests/test_litterrobot.py::test_property_type_pairwise[cycles_after_drawer_full-LitterRobot4-LitterRobot5] PASSED [ 15%]
tests/test_litterrobot.py::test_property_type_pairwise[extended_scale_activity-LitterRobot3-LitterRobot4] PASSED [ 16%]
tests/test_litterrobot.py::test_property_type_pairwise[extended_scale_activity-LitterRobot3-LitterRobot5] PASSED [ 16%]
tests/test_litterrobot.py::test_property_type_pairwise[extended_scale_activity-LitterRobot4-LitterRobot5] PASSED [ 16%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware-LitterRobot3-LitterRobot4] PASSED [ 16%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware-LitterRobot3-LitterRobot5] PASSED [ 16%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware-LitterRobot4-LitterRobot5] PASSED [ 16%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware_update_status-LitterRobot3-LitterRobot4] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware_update_status-LitterRobot3-LitterRobot5] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware_update_status-LitterRobot4-LitterRobot5] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware_update_triggered-LitterRobot3-LitterRobot4] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware_update_triggered-LitterRobot3-LitterRobot5] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[firmware_update_triggered-LitterRobot4-LitterRobot5] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[globe_motor_fault_status-LitterRobot3-LitterRobot4] PASSED [ 17%]
tests/test_litterrobot.py::test_property_type_pairwise[globe_motor_fault_status-LitterRobot3-LitterRobot5] PASSED [ 18%]
tests/test_litterrobot.py::test_property_type_pairwise[globe_motor_fault_status-LitterRobot4-LitterRobot5] PASSED [ 18%]
tests/test_litterrobot.py::test_property_type_pairwise[glob</pre>

python314Packages.pylitterbot
<pre>ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_camera_audio - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_get_activities - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_sleep_mode - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_reassign_pet_visit - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_litterrobot5.py::test_litter_robot_5_set_night_light_settings - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_setup - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds0-Sphynx] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds1-British Shorthair] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds2-Mixed-breed] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds3-Mixed-breed] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[breeds4-Unknown] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_breeds[None-Unknown] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_with_unexpected_values - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_weight_history - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_fetch_pet_by_id - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_refresh - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_pet.py::test_pet_refresh_no_data - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_session.py::test_token_refresh - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_session.py::test_not_authorized - PermissionError: [Errno 1] Operation not permitted
================= 588 passed, 2 warnings, 81 errors in 20.67s ==================</pre>
