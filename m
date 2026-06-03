From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.asyncio-throttle: migrate to pyproject
Date: Wed, 03 Jun 2026 15:15:47 +0000
Message-ID: <527601.c4613906837@nixpkgs.nixlore.dev>
In-Reply-To: <527601@nixpkgs.nixlore.dev>
References: <527601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527601#issuecomment-4613906837
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527601`
Commit: [`09c40f1c98588aa66900e5c10dcb7b4e08120b8e`](https://github.com/NixOS/nixpkgs/commit/09c40f1c98588aa66900e5c10dcb7b4e08120b8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09c40f1c98588aa66900e5c10dcb7b4e08120b8e..pull/527601/head))
Merge: [`e87debd40c2a31506e7a0f5d20ac9e2f233bdda1`](https://github.com/NixOS/nixpkgs/commit/e87debd40c2a31506e7a0f5d20ac9e2f233bdda1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26893119745

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.thewatchman

  :white_check_mark: 44 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- python313Packages.aiohue
- python313Packages.aiohue.dist
- python313Packages.asyncio-throttle
- python313Packages.asyncio-throttle.dist
- python313Packages.deezer-python-async
- python313Packages.deezer-python-async.dist
- python313Packages.ircrobots
- python313Packages.ircrobots.dist
- python314Packages.aiohue
- python314Packages.aiohue.dist
- python314Packages.asyncio-throttle
- python314Packages.asyncio-throttle.dist
- python314Packages.deezer-python-async
- python314Packages.deezer-python-async.dist
- python314Packages.homeassistant-stubs
- python314Packages.homeassistant-stubs.dist
- python314Packages.ircrobots
- python314Packages.ircrobots.dist
- tests.home-assistant-components.hue

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mypyllant
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/dfg12ykf6cs1cj2vigk5xdczc21pcknf-python3.14-signalkraft-mypyllant-0.9.13
checking for references to /build/ in /nix/store/dfg12ykf6cs1cj2vigk5xdczc21pcknf-python3.14-signalkraft-mypyllant-0.9.13...
patching script interpreter paths in /nix/store/dfg12ykf6cs1cj2vigk5xdczc21pcknf-python3.14-signalkraft-mypyllant-0.9.13
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;manifestCheckPhase&quot; }
Executing manifestCheckPhase
Checking manifests ./custom_components/mypyllant/manifest.json
  - myPyllant==0.9.10 not satisfied by version 0.9.12</pre>

home-assistant-custom-components.thewatchman
<pre>    raise_contains_mocks(data_to_write)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/r0lkv1y72gg9nbjmq8nbj8bsqw9lbprf-python3.14-pytest-homeassistant-custom-component-0.13.333/lib/python3.14/site-packages/pytest_homeassistant_custom_component/common.py&quot;, line 1751, in raise_contains_mocks
    raise_contains_mocks(dict_value)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/r0lkv1y72gg9nbjmq8nbj8bsqw9lbprf-python3.14-pytest-homeassistant-custom-component-0.13.333/lib/python3.14/site-packages/pytest_homeassistant_custom_component/common.py&quot;, line 1751, in raise_contains_mocks
    raise_contains_mocks(dict_value)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/r0lkv1y72gg9nbjmq8nbj8bsqw9lbprf-python3.14-pytest-homeassistant-custom-component-0.13.333/lib/python3.14/site-packages/pytest_homeassistant_custom_component/common.py&quot;, line 1747, in raise_contains_mocks
    raise TypeError(val)
TypeError: &lt;AsyncMock name=&#x27;async_parse().duration&#x27; id=&#x27;140737109644960&#x27;&gt;
--------------------------- Captured stderr teardown ---------------------------
INFO:custom_components.watchman:Watchman integration successfully unloaded.
---------------------------- Captured log teardown -----------------------------
INFO     custom_components.watchman:__init__.py:185 Watchman integration successfully unloaded.
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
FAILED tests/tests/test_coordinator_delay.py::test_debounce_rescan - AssertionError: Expected &#x27;async_parse&#x27; to not have been called. Called 1 ti...
================= 1 failed, 67 passed, 2 deselected in 18.57s ==================</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.thewatchman

  :white_check_mark: 43 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- python313Packages.aiohue
- python313Packages.aiohue.dist
- python313Packages.asyncio-throttle
- python313Packages.asyncio-throttle.dist
- python313Packages.deezer-python-async
- python313Packages.deezer-python-async.dist
- python313Packages.ircrobots
- python313Packages.ircrobots.dist
- python314Packages.aiohue
- python314Packages.aiohue.dist
- python314Packages.asyncio-throttle
- python314Packages.asyncio-throttle.dist
- python314Packages.deezer-python-async
- python314Packages.deezer-python-async.dist
- python314Packages.homeassistant-stubs
- python314Packages.homeassistant-stubs.dist
- python314Packages.ircrobots
- python314Packages.ircrobots.dist
- tests.home-assistant-components.hue

---

Error logs: `aarch64-linux`

home-assistant-custom-components.homematicip_local
<pre>    zeroconf = HaZeroconf(**_async_get_zc_args(hass))
  File &quot;/nix/store/dylq8wq6z7vbs5zlkwr8zkcm0fwg26hn-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_core.py&quot;, line 182, in __init__
    listen_socket, respond_sockets = create_sockets(interfaces, unicast, ip_version, apple_p2p=apple_p2p)
                                     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/dylq8wq6z7vbs5zlkwr8zkcm0fwg26hn-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py&quot;, line 459, in create_sockets
    add_multicast_member(cast(socket.socket, listen_socket), interface)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/dylq8wq6z7vbs5zlkwr8zkcm0fwg26hn-python3.14-zeroconf-0.148.0/lib/python3.14/site-packages/zeroconf/_utils/net.py&quot;, line 350, in add_multicast_member
    listen_socket.setsockopt(socket.IPPROTO_IP, socket.IP_ADD_MEMBERSHIP, _value)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 19] No such device
=============================== warnings summary ===============================
tests/helper.py:177
  /build/source/tests/helper.py:177: SyntaxWarning: &#x27;return&#x27; in a &#x27;finally&#x27; block
    return data_point

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_config_flow.py::TestReauthFlow::test_reauth_flow_success - Failed: Lingering timer after test &lt;TimerHandle when=609.948745389 Store._a...
============ 551 passed, 1 deselected, 1 warning, 1 error in 44.35s ============</pre>

home-assistant-custom-components.mypyllant
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/y3v49vs8nvvyg89z66bzk01dh108dxhq-python3.14-signalkraft-mypyllant-0.9.13
checking for references to /build/ in /nix/store/y3v49vs8nvvyg89z66bzk01dh108dxhq-python3.14-signalkraft-mypyllant-0.9.13...
patching script interpreter paths in /nix/store/y3v49vs8nvvyg89z66bzk01dh108dxhq-python3.14-signalkraft-mypyllant-0.9.13
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;manifestCheckPhase&quot; }
Executing manifestCheckPhase
Checking manifests ./custom_components/mypyllant/manifest.json
  - myPyllant==0.9.10 not satisfied by version 0.9.12</pre>

home-assistant-custom-components.thewatchman
<pre>    raise_contains_mocks(data_to_write)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/brym21vmh3yacbw29ihnqjn4cngz7zai-python3.14-pytest-homeassistant-custom-component-0.13.333/lib/python3.14/site-packages/pytest_homeassistant_custom_component/common.py&quot;, line 1751, in raise_contains_mocks
    raise_contains_mocks(dict_value)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/brym21vmh3yacbw29ihnqjn4cngz7zai-python3.14-pytest-homeassistant-custom-component-0.13.333/lib/python3.14/site-packages/pytest_homeassistant_custom_component/common.py&quot;, line 1751, in raise_contains_mocks
    raise_contains_mocks(dict_value)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/brym21vmh3yacbw29ihnqjn4cngz7zai-python3.14-pytest-homeassistant-custom-component-0.13.333/lib/python3.14/site-packages/pytest_homeassistant_custom_component/common.py&quot;, line 1747, in raise_contains_mocks
    raise TypeError(val)
TypeError: &lt;AsyncMock name=&#x27;async_parse().duration&#x27; id=&#x27;281474576849888&#x27;&gt;
--------------------------- Captured stderr teardown ---------------------------
INFO:custom_components.watchman:Watchman integration successfully unloaded.
---------------------------- Captured log teardown -----------------------------
INFO     custom_components.watchman:__init__.py:185 Watchman integration successfully unloaded.
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
FAILED tests/tests/test_coordinator_delay.py::test_debounce_rescan - AssertionError: Expected &#x27;async_parse&#x27; to not have been called. Called 1 ti...
================= 1 failed, 67 passed, 2 deselected in 16.71s ==================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- python313Packages.aiohue
- python313Packages.aiohue.dist
- python313Packages.asyncio-throttle
- python313Packages.asyncio-throttle.dist
- python313Packages.deezer-python-async
- python313Packages.deezer-python-async.dist
- python313Packages.ircrobots
- python313Packages.ircrobots.dist
- python314Packages.aiohue
- python314Packages.aiohue.dist
- python314Packages.asyncio-throttle
- python314Packages.asyncio-throttle.dist
- python314Packages.deezer-python-async
- python314Packages.deezer-python-async.dist
- python314Packages.ircrobots
- python314Packages.ircrobots.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 16 packages built:

- python313Packages.aiohue
- python313Packages.aiohue.dist
- python313Packages.asyncio-throttle
- python313Packages.asyncio-throttle.dist
- python313Packages.deezer-python-async
- python313Packages.deezer-python-async.dist
- python313Packages.ircrobots
- python313Packages.ircrobots.dist
- python314Packages.aiohue
- python314Packages.aiohue.dist
- python314Packages.asyncio-throttle
- python314Packages.asyncio-throttle.dist
- python314Packages.deezer-python-async
- python314Packages.deezer-python-async.dist
- python314Packages.ircrobots
- python314Packages.ircrobots.dist
