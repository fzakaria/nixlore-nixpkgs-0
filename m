From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.caio: 0.12.9 -> 0.12.10
Date: Sat, 24 Oct 2026 17:04:33 +0000
Message-ID: <578381.c6387059235@nixpkgs.nixlore.dev>
In-Reply-To: <578381@nixpkgs.nixlore.dev>
References: <578381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578381#issuecomment-6387059235
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578381`
Commit: `024323b91b4ed8d422785a9422a477944fcca88f`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python313Packages.prefect
- prefect
- python314Packages.prefect
- tests.home-assistant-components.velbus

  ✅ 24 packages built:

- python313Packages.caio
- python313Packages.aiofile
- python314Packages.aiofile
- python314Packages.caio
- python313Packages.velbus-aio
- python313Packages.urllib3-future
- python313Packages.niquests
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.urllib3-future
- python314Packages.niquests
- python314Packages.velbus-aio
- home-assistant-custom-components.ha_mcp_tools
- python314Packages.caldav
- gtg
- music-assistant
- calendar-cli
- python313Packages.caldav
- errands
- open-web-calendar
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.caldav

---

python313Packages.prefect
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

tests.home-assistant-components.velbus
<pre>2026-10-24 16:57:03.214 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new light.velbus entity: light.dimmer_full_name_dimmer
2026-10-24 16:57:03.215 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new light.velbus entity: light.bedroom_kid_1_led_buttonon
2026-10-24 16:57:03.217 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-10-24 16:57:03.218 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up velbus.sensor
2026-10-24 16:57:03.222 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter
2026-10-24 16:57:03.223 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2026-10-24 16:57:03.226 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.living_room_temperature
2026-10-24 16:57:03.227 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_sensornumber
2026-10-24 16:57:03.228 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_lightsensor
2026-10-24 16:57:03.232 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-10-24 16:57:03.243 INFO     MainThread homeassistant.components.select:entity_platform.py:484 Setting up velbus.select
2026-10-24 16:57:03.245 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new select.velbus entity: select.kitchen_select
2026-10-24 16:57:03.252 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-10-24 16:57:03.254 INFO     MainThread homeassistant.components.switch:entity_platform.py:484 Setting up velbus.switch
2026-10-24 16:57:03.262 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new switch.velbus entity: switch.living_room_relayname
--------------------------- snapshot report summary ----------------------------
32 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/velbus/test_services.py::test_clear_cache - Failed: Description not found for placeholder `path` in component.velbus.ex...
========================= 78 passed, 1 error in 27.02s =========================</pre>
