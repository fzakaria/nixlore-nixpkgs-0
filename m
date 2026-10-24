From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiothreads: 1.1.1 -> 1.1.4, python3Packages.aiomisc: 18.0.28 -> 18.0.37
Date: Sat, 24 Oct 2026 16:44:18 +0000
Message-ID: <578359.c6386847286@nixpkgs.nixlore.dev>
In-Reply-To: <578359@nixpkgs.nixlore.dev>
References: <578359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578359#issuecomment-6386847286
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578359`
Commit: `d87ee9bdcdda7806f2beb7148af4e92698cecc8b`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- tests.home-assistant-components.velbus
- prefect
- python314Packages.prefect
- python313Packages.prefect

  ✅ 30 packages built:

- python313Packages.aiothreads
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.caio
- python313Packages.aiofile
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiothreads
- python314Packages.caio
- python313Packages.velbus-aio
- python313Packages.py-key-value-aio
- python314Packages.niquests
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.urllib3-future
- python313Packages.pydocket
- python313Packages.niquests
- python313Packages.urllib3-future
- home-assistant-custom-components.ha_mcp_tools
- python314Packages.velbus-aio
- python314Packages.caldav
- calendar-cli
- tests.home-assistant-components.caldav
- python313Packages.caldav
- open-web-calendar
- gtg
- tests.home-assistant-components.litterrobot
- errands
- music-assistant

---

tests.home-assistant-components.velbus
<pre>2026-10-24 16:33:39.587 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new cover.velbus entity: cover.basement_covername
2026-10-24 16:33:39.592 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new cover.velbus entity: cover.basement_covernamenopos
2026-10-24 16:33:39.594 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-10-24 16:33:39.599 INFO     MainThread homeassistant.components.select:entity_platform.py:484 Setting up velbus.select
2026-10-24 16:33:39.600 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new select.velbus entity: select.kitchen_select
2026-10-24 16:33:39.603 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-10-24 16:33:39.605 INFO     MainThread homeassistant.components.switch:entity_platform.py:484 Setting up velbus.switch
2026-10-24 16:33:39.606 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new switch.velbus entity: switch.living_room_relayname
2026-10-24 16:33:39.611 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-10-24 16:33:39.611 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up velbus.sensor
2026-10-24 16:33:39.613 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter
2026-10-24 16:33:39.617 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2026-10-24 16:33:39.618 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.living_room_temperature
2026-10-24 16:33:39.619 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_sensornumber
2026-10-24 16:33:39.623 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_lightsensor
--------------------------- snapshot report summary ----------------------------
32 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/velbus/test_services.py::test_clear_cache - Failed: Description not found for placeholder `path` in component.velbus.ex...
========================= 78 passed, 1 error in 24.43s =========================</pre>

prefect
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /build/source is not in a Git repository
Successfully built prefect-3.8.6-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.8.6-py3-none-any.whl
  - websockets&lt;17.0,&gt;=15.0.1 not satisfied by version 17.0.1</pre>
