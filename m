From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiothreads: 1.1.1 -> 1.1.4
Date: Mon, 19 Oct 2026 07:22:03 +0000
Message-ID: <568590.c6261920026@nixpkgs.nixlore.dev>
In-Reply-To: <568590@nixpkgs.nixlore.dev>
References: <568590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568590#issuecomment-6261920026
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568590`
Commit: `194060053463c40f59ef126035f438f514b768b4`

---
### `x86_64-linux`

  ⏩ 2 packages present in ofBorg's evaluation, but not found in the checkout:

- python313Packages.caldav_2
- python314Packages.caldav_2

  ❌ 15 packages failed to build:

- prefect
- python313Packages.niquests
- python313Packages.prefect
- python313Packages.urllib3-future
- calendar-cli
- python314Packages.niquests
- python314Packages.prefect
- python314Packages.urllib3-future
- python313Packages.caldav
- python314Packages.caldav
- open-web-calendar
- tests.home-assistant-components.velbus
- tests.home-assistant-components.caldav
- errands
- gtg

  ✅ 29 packages built:

- python313Packages.aiothreads
- python313Packages.caio
- python313Packages.aiofile
- python313Packages.aiomisc-pytest
- python313Packages.aiomisc
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiothreads
- python314Packages.caio
- python314Packages.fastmcp
- python314Packages.ha-mcp
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.pylitterbot
- python314Packages.velbus-aio
- ha-mcp
- python313Packages.fastmcp
- mcp-nixos
- oterm
- python313Packages.ha-mcp
- python313Packages.pylitterbot
- home-assistant-custom-components.ha_mcp_tools
- pdf-mcp
- music-assistant
- tests.home-assistant-components.litterrobot

---

Error logs: `x86_64-linux`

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

python313Packages.urllib3-future
<pre>SKIPPED [99] Test requires TLSv1.1
SKIPPED [88] Skipping base test class
SKIPPED [24] Only runs on IPv6 systems
SKIPPED [19] Test requires IPv6 on loopback
SKIPPED [12] Can&#x27;t resolve localhost.
SKIPPED [6] third-party `zstandard` decompressobj does not support max_length; bomb-prevention requires stdlib `compression.zstd`
SKIPPED [4] only run if a brotli library is absent
SKIPPED [4] set ciphers test for TLSv1.2 only
SKIPPED [4] IPv6 not available
SKIPPED [3] urllib3 uses Content-Length in this case
SKIPPED [2] Requires an alternative TLS backend
SKIPPED [2] only run if a python-zstandard library is not installed
SKIPPED [1] could not import &#x27;compression.zstd&#x27;: No module named &#x27;compression&#x27;
SKIPPED [1] rtls is not installed
SKIPPED [1] utls is not installed
SKIPPED [1] rtls backend is not installed
SKIPPED [1] utls backend is not installed
SKIPPED [1] ssl.PROTOCOL_TLSv1_3 isn&#x27;t available
SKIPPED [1] Test requires a non-stdlib ssl backend (rtls/utls)
= 34 failed, 4667 passed, 1504 skipped, 18 deselected, 38 warnings in 5507.95s (1:31:47) =</pre>

python314Packages.urllib3-future
<pre>SKIPPED [528] Can&#x27;t run the test because the network is unreachable
SKIPPED [99] Test requires TLSv1
SKIPPED [99] Test requires TLSv1.1
SKIPPED [88] Skipping base test class
SKIPPED [24] Only runs on IPv6 systems
SKIPPED [19] Test requires IPv6 on loopback
SKIPPED [16] only run if a python-zstandard library is installed
SKIPPED [12] Can&#x27;t resolve localhost.
SKIPPED [4] only run if a brotli library is absent
SKIPPED [4] set ciphers test for TLSv1.2 only
SKIPPED [4] IPv6 not available
SKIPPED [3] urllib3 uses Content-Length in this case
SKIPPED [2] Requires an alternative TLS backend
SKIPPED [1] rtls is not installed
SKIPPED [1] utls is not installed
SKIPPED [1] rtls backend is not installed
SKIPPED [1] utls backend is not installed
SKIPPED [1] ssl.PROTOCOL_TLSv1_3 isn&#x27;t available
SKIPPED [1] Test requires a non-stdlib ssl backend (rtls/utls)
= 34 failed, 4660 passed, 1511 skipped, 18 deselected, 40 warnings in 5506.26s (1:31:46) =</pre>

tests.home-assistant-components.velbus
<pre>2026-10-18 16:43:29.168 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new climate.velbus entity: climate.living_room_temperature
2026-10-18 16:43:29.169 INFO     MainThread homeassistant.setup:setup.py:393 Setting up cover
2026-10-18 16:43:29.171 INFO     MainThread homeassistant.components.cover:entity_platform.py:484 Setting up velbus.cover
2026-10-18 16:43:29.172 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new cover.velbus entity: cover.basement_covername
2026-10-18 16:43:29.172 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new cover.velbus entity: cover.basement_covernamenopos
2026-10-18 16:43:29.173 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-10-18 16:43:29.174 INFO     MainThread homeassistant.components.select:entity_platform.py:484 Setting up velbus.select
2026-10-18 16:43:29.175 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new select.velbus entity: select.kitchen_select
2026-10-18 16:43:29.176 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-10-18 16:43:29.176 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up velbus.sensor
2026-10-18 16:43:29.177 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter
2026-10-18 16:43:29.178 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_buttoncounter_counter
2026-10-18 16:43:29.179 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.living_room_temperature
2026-10-18 16:43:29.179 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_sensornumber
2026-10-18 16:43:29.180 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.velbus entity: sensor.input_lightsensor
--------------------------- snapshot report summary ----------------------------
32 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/velbus/test_services.py::test_clear_cache - Failed: Description not found for placeholder `path` in component.velbus.ex...
========================= 78 passed, 1 error in 7.89s ==========================</pre>
