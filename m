From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serialx: 1.0.0 -> 1.1.1
Date: Tue, 24 Mar 2026 15:38:20 +0000
Message-ID: <503058.c4119275691@nixpkgs.nixlore.dev>
In-Reply-To: <503058@nixpkgs.nixlore.dev>
References: <503058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503058#issuecomment-4119275691
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503058`
Commit: [`2e60a91ce9d01d70e77c733337a3453e6bf60074`](https://github.com/NixOS/nixpkgs/commit/2e60a91ce9d01d70e77c733337a3453e6bf60074) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e60a91ce9d01d70e77c733337a3453e6bf60074..pull/503058/head))
Merge: [`fdb7ada40e410fb700c917909504f8f234ea969f`](https://github.com/NixOS/nixpkgs/commit/fdb7ada40e410fb700c917909504f8f234ea969f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23497721148

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.otbr

  :white_check_mark: 11 packages built:

- python313Packages.serialx
- python313Packages.serialx.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- tests.home-assistant-component-tests.hassio
- tests.home-assistant-component-tests.homeassistant_connect_zbt2
- tests.home-assistant-component-tests.homeassistant_green
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homeassistant_sky_connect
- tests.home-assistant-component-tests.homeassistant_yellow
- tests.home-assistant-component-tests.zha

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.otbr
<pre>    channel = await platform.async_get_channel(hass)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/otbr/silabs_multiprotocol.py&quot;, line 53, in async_get_otbr_data_wrapper
    data = config_entry.runtime_data
           ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
================== 100 passed, 2 warnings, 2 errors in 15.33s ==================</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- tests.home-assistant-component-tests.homeassistant_connect_zbt2
- tests.home-assistant-component-tests.homeassistant_sky_connect
- tests.home-assistant-component-tests.otbr

  :white_check_mark: 9 packages built:

- python313Packages.serialx
- python313Packages.serialx.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- tests.home-assistant-component-tests.hassio
- tests.home-assistant-component-tests.homeassistant_green
- tests.home-assistant-component-tests.homeassistant_hardware
- tests.home-assistant-component-tests.homeassistant_yellow
- tests.home-assistant-component-tests.zha

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.homeassistant_connect_zbt2
<pre>2026-03-24 15:31:52.278 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new switch.homeassistant_connect_zbt2 entity: switch.home_assistant_connect_zbt_2_80b54eefae18_beta_firmware_updates
2026-03-24 15:31:52.283 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded update from homeassistant.components.update
2026-03-24 15:31:52.283 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-03-24 15:31:52.285 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
2026-03-24 15:31:52.286 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new update.homeassistant_connect_zbt2 entity: update.home_assistant_connect_zbt_2_80b54eefae18_firmware
2026-03-24 15:31:52.293 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_connect_zbt2.switch
2026-03-24 15:31:52.295 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_connect_zbt2/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 17 passed, 2 warnings in 2.91s ===================</pre>

tests.home-assistant-component-tests.homeassistant_sky_connect
<pre>2026-03-24 15:32:08.103 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
2026-03-24 15:32:08.104 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new update.homeassistant_sky_connect entity: update.home_assistant_skyconnect_3c0ed67c_firmware
2026-03-24 15:32:08.108 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-03-24 15:32:08.110 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_sky_connect.switch
2026-03-24 15:32:08.111 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new switch.homeassistant_sky_connect entity: switch.home_assistant_skyconnect_3c0ed67c_beta_firmware_updates
2026-03-24 15:32:08.117 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_sky_connect.switch
2026-03-24 15:32:08.119 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_sky_connect/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 31 passed, 2 warnings in 4.99s ===================</pre>

tests.home-assistant-component-tests.otbr
<pre>    channel = await platform.async_get_channel(hass)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/otbr/silabs_multiprotocol.py&quot;, line 53, in async_get_otbr_data_wrapper
    data = config_entry.runtime_data
           ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
================== 100 passed, 2 warnings, 2 errors in 8.61s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.serialx
- python313Packages.serialx.dist
- python314Packages.serialx
- python314Packages.serialx.dist

---

Error logs: `x86_64-darwin`

python313Packages.serialx
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: serialx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_compat_tools_module\) --numprocesses=3
ImportError while loading conftest &#x27;/nix/build/nix-6540-217129821/source/tests/conftest.py&#x27;.
tests/conftest.py:15: in &lt;module&gt;
    import serialx
serialx/__init__.py:32: in &lt;module&gt;
    from .platforms import Serial, SerialTransport, list_serial_ports
serialx/platforms/__init__.py:25: in &lt;module&gt;
    from .serial_darwin import (
serialx/platforms/serial_darwin.py:11: in &lt;module&gt;
    from serialx._serialx_rust import list_serial_ports_darwin_impl
E   ModuleNotFoundError: No module named &#x27;serialx._serialx_rust&#x27;</pre>

python314Packages.serialx
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: serialx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_compat_tools_module\) --numprocesses=3
ImportError while loading conftest &#x27;/nix/build/nix-6540-217129822/source/tests/conftest.py&#x27;.
tests/conftest.py:15: in &lt;module&gt;
    import serialx
serialx/__init__.py:32: in &lt;module&gt;
    from .platforms import Serial, SerialTransport, list_serial_ports
serialx/platforms/__init__.py:25: in &lt;module&gt;
    from .serial_darwin import (
serialx/platforms/serial_darwin.py:11: in &lt;module&gt;
    from serialx._serialx_rust import list_serial_ports_darwin_impl
E   ModuleNotFoundError: No module named &#x27;serialx._serialx_rust&#x27;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.serialx
- python313Packages.serialx.dist
- python314Packages.serialx
- python314Packages.serialx.dist

---

Error logs: `aarch64-darwin`

python313Packages.serialx
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: serialx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_compat_tools_module\) --numprocesses=3
ImportError while loading conftest &#x27;/nix/build/nix-4602-2983034088/source/tests/conftest.py&#x27;.
tests/conftest.py:15: in &lt;module&gt;
    import serialx
serialx/__init__.py:32: in &lt;module&gt;
    from .platforms import Serial, SerialTransport, list_serial_ports
serialx/platforms/__init__.py:25: in &lt;module&gt;
    from .serial_darwin import (
serialx/platforms/serial_darwin.py:11: in &lt;module&gt;
    from serialx._serialx_rust import list_serial_ports_darwin_impl
E   ModuleNotFoundError: No module named &#x27;serialx._serialx_rust&#x27;</pre>

python314Packages.serialx
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: serialx
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_compat_tools_module\) --numprocesses=3
ImportError while loading conftest &#x27;/nix/build/nix-4602-2983034089/source/tests/conftest.py&#x27;.
tests/conftest.py:15: in &lt;module&gt;
    import serialx
serialx/__init__.py:32: in &lt;module&gt;
    from .platforms import Serial, SerialTransport, list_serial_ports
serialx/platforms/__init__.py:25: in &lt;module&gt;
    from .serial_darwin import (
serialx/platforms/serial_darwin.py:11: in &lt;module&gt;
    from serialx._serialx_rust import list_serial_ports_darwin_impl
E   ModuleNotFoundError: No module named &#x27;serialx._serialx_rust&#x27;</pre>
