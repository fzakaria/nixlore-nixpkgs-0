From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Thu, 10 Sep 2026 20:08:47 +0000
Message-ID: <547702.c5624768220@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#issuecomment-5624768220
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this three times and the failures were reproducible. I haven't checked if any of these are present on master yet.

Edit:

Also fails on master:
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.pirate-weather
- python314Packages.alexapy (propagated from python314Packages.authcaptureproxy)
- python314Packages.cement
- python314Packages.dataprep-ml
- python314Packages.kestra
- python314Packages.mindsdb-evaluator (propagated from python314Packages.type-infer)
- python314Packages.type-infer
- sylkserver (propagated from python314Packages.cement)

The python313 variants most likely fail for the same reasons.

New failures (!):
- go-librespot
- python314Packages.sendspin (aiosendspin version mismatch)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547702`
Commit: `39140c6057dadbd876efc917bc0c627d4e7fdb9d`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- lazyspotify
- python313Packages.clldutils
- python313Packages.hikari-lightbulb
- python314Packages.clldutils
- python314Packages.hikari-lightbulb

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 18 packages failed to build:

- go-librespot
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.pirate-weather
- python313Packages.alexapy
- python313Packages.cement
- python313Packages.dataprep-ml
- python313Packages.kestra
- python313Packages.mindsdb-evaluator
- python313Packages.sendspin
- python313Packages.type-infer
- python314Packages.alexapy
- python314Packages.cement
- python314Packages.dataprep-ml
- python314Packages.kestra
- python314Packages.mindsdb-evaluator
- python314Packages.sendspin
- python314Packages.type-infer
- sylkserver

  :white_check_mark: 233 packages built:

- airplay-cli
- apache-airflow
- beets
- calendar-cli
- coolercontrol.coolercontrold
- cot
- docling
- docling-serve
- errands
- errbot
- esphome-device-builder
- fastflix
- ffmpeg-normalize
- gcovr
- gnomeExtensions.freon
- gtg
- ha-mcp
- heretic
- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.ha_mcp_tools
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.localthings
- home-assistant-custom-components.mass-queue
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.systemair
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- hyperglot
- immich-machine-learning
- ledfx
- liquidctl
- mcdreforged
- mcp-nixos
- mkchromecast
- moodle-dl
- music-assistant
- octoprint
- online-judge-template-generator
- online-judge-tools
- online-judge-verify-helper
- open-web-calendar
- open-webui
- oterm
- owocr
- pdf-mcp
- prefect
- python313Packages.aiofile
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.aiosendspin
- python313Packages.aiosendspin-mpris
- python313Packages.amazon-ion
- python313Packages.ax-platform
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.caio
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.chat-downloader
- python313Packages.colorlog
- python313Packages.cot
- python313Packages.cpace
- python313Packages.dask-gateway-server
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.fastmcp
- python313Packages.ffmpeg-normalize
- python313Packages.ha-mcp
- python313Packages.heretic-llm
- python313Packages.hikari
- python313Packages.hikari-crescent
- python313Packages.jaraco-abode
- python313Packages.langchain-perplexity
- python313Packages.liquidctl
- python313Packages.livisi
- python313Packages.llama-index-readers-docling
- python313Packages.lupupy
- python313Packages.mcdreforged
- python313Packages.midea-local
- python313Packages.music-assistant-client
- python313Packages.music-assistant-models
- python313Packages.niquests
- python313Packages.nox
- python313Packages.online-judge-api-client
- python313Packages.online-judge-tools
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.perplexityai
- python313Packages.prefect
- python313Packages.py-build-cmake
- python313Packages.py-key-value-aio
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pydocket
- python313Packages.pyenvisalink
- python313Packages.pyisy
- python313Packages.pylitterbot
- python313Packages.pymoo
- python313Packages.pypca
- python313Packages.pysim
- python313Packages.rapidocr
- python313Packages.riscof
- python313Packages.riscv-isac
- python313Packages.soco
- python313Packages.syne-tune
- python313Packages.urllib3-future
- python313Packages.usearch
- python313Packages.velbus-aio
- python313Packages.whisperx
- python313Packages.yappi
- python313Packages.zenlog
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.aiosendspin
- python314Packages.aiosendspin-mpris
- python314Packages.amazon-ion
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.caio
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.chat-downloader
- python314Packages.colorlog
- python314Packages.cot
- python314Packages.cpace
- python314Packages.dask-gateway-server
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.fastmcp
- python314Packages.ffmpeg-normalize
- python314Packages.ha-mcp
- python314Packages.heretic-llm
- python314Packages.hikari
- python314Packages.hikari-crescent
- python314Packages.homeassistant-stubs
- python314Packages.jaraco-abode
- python314Packages.langchain-perplexity
- python314Packages.liquidctl
- python314Packages.livisi
- python314Packages.llama-index-readers-docling
- python314Packages.lupupy
- python314Packages.mcdreforged
- python314Packages.midea-local
- python314Packages.music-assistant-client
- python314Packages.music-assistant-models
- python314Packages.niquests
- python314Packages.nox
- python314Packages.online-judge-api-client
- python314Packages.online-judge-tools
- python314Packages.optuna
- python314Packages.perplexityai
- python314Packages.prefect
- python314Packages.py-build-cmake
- python314Packages.py-key-value-aio
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pydocket
- python314Packages.pyenvisalink
- python314Packages.pyisy
- python314Packages.pylitterbot
- python314Packages.pymoo
- python314Packages.pypca
- python314Packages.pysim
- python314Packages.rapidocr
- python314Packages.riscof
- python314Packages.riscv-isac
- python314Packages.soco
- python314Packages.urllib3-future
- python314Packages.usearch
- python314Packages.velbus-aio
- python314Packages.vtherm-api
- python314Packages.whisperx
- python314Packages.yappi
- python314Packages.zenlog
- quodlibet-full
- quodlibet-xine-full
- radio-active
- rapid-photo-downloader
- redlist
- sbomnix
- soco-cli
- supergee
- tests.home-assistant-components.abode
- tests.home-assistant-components.caldav
- tests.home-assistant-components.envisalink
- tests.home-assistant-components.isy994
- tests.home-assistant-components.litterrobot
- tests.home-assistant-components.livisi
- tests.home-assistant-components.lupusec
- tests.home-assistant-components.midea
- tests.home-assistant-components.music_assistant
- tests.home-assistant-components.sonos
- tests.home-assistant-components.velbus
- usearch
- vectorcode
- vimPlugins.vectorcode-nvim
- virtnbdbackup
- vunnel
- whisper-ctranslate2
- whisperx
- world-serpant-search

---

Error logs: `x86_64-linux`

go-librespot
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xirmxprvizclbph5s8j5yakn69fj7s3g-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./cmd/daemon
# github.com/devgianlu/go-librespot/mp3
# [pkg-config --cflags  -- libmpg123]
Package libmpg123 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libmpg123.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;libmpg123&#x27; found</pre>

home-assistant-custom-components.moonraker
<pre>tests/test_api.py: 2 warnings
tests/test_binary_sensor.py: 16 warnings
tests/test_button.py: 27 warnings
tests/test_camera.py: 21 warnings
tests/test_config_flow.py: 19 warnings
tests/test_init.py: 23 warnings
tests/test_light.py: 8 warnings
tests/test_number.py: 17 warnings
tests/test_sensor.py: 49 warnings
tests/test_switch.py: 6 warnings
  /nix/store/ss2cykmbdmzfn0wrpcyjaiy7y0x8lfra-python3.14-moonraker-api-2.0.6/lib/python3.14/site-packages/moonraker_api/websockets/websocketclient.py:114: DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    self._loop = loop or asyncio.get_event_loop_policy().get_event_loop()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_init.py::test_set_custom_gcode_service - RuntimeError: Detected code that uses `device_registry.devices` as a mappin...
FAILED tests/test_init.py::test_send_gcode_list_payload_normalizes_script - RuntimeError: Detected code that uses `device_registry.devices` as a mappin...
FAILED tests/test_init.py::test_send_gcode_empty_payload_skips_send - RuntimeError: Detected code that uses `device_registry.devices` as a mappin...
FAILED tests/test_init.py::test_send_gcode_accepts_config_entry_id_and_deduplicates - RuntimeError: Detected code that uses `device_registry.devices` as a mappin...
================= 4 failed, 236 passed, 188 warnings in 39.24s =================</pre>

home-assistant-custom-components.pirate-weather
<pre>INFO:homeassistant.helpers.entity_registry:Registered new sensor.pirateweather entity: sensor.pirateweather_summary
------------------------------ Captured log call -------------------------------
INFO     homeassistant.loader:loader.py:796 Loaded pirateweather from custom_components.pirateweather
WARNING  homeassistant.loader:loader.py:711 We found a custom integration pirateweather which has not been tested by Home Assistant. This component might cause stability problems, be sure to disable it if you experience issues with Home Assistant
INFO     homeassistant.setup:setup.py:393 Setting up pirateweather
INFO     homeassistant.loader:loader.py:796 Loaded sensor from homeassistant.components.sensor
INFO     homeassistant.setup:setup.py:393 Setting up sensor
INFO     homeassistant.components.sensor:entity_platform.py:484 Setting up pirateweather.sensor
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.pirateweather entity: sensor.pirateweather_temperature
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.pirateweather entity: sensor.pirateweather_humidity
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.pirateweather entity: sensor.pirateweather_pressure
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1612 Registered new sensor.pirateweather entity: sensor.pirateweather_summary
--------------------------- Captured stderr teardown ---------------------------
INFO:custom_components.pirateweather:Unloading Pirate Weather
---------------------------- Captured log teardown -----------------------------
INFO     custom_components.pirateweather:__init__.py:204 Unloading Pirate Weather
=========================== short test summary info ============================
FAILED tests/test_init.py::test_setup_entry - RuntimeError: Detected code that calls `device_registry.async_get_device`, ...
FAILED tests/test_sensor.py::test_sensor_setup - RuntimeError: Detected code that calls `device_registry.async_get_device`, ...
========================= 2 failed, 17 passed in 1.30s =========================</pre>

python313Packages.cement
<pre>    deprecate(&#x27;3.0.8-1&#x27;)

tests/core/test_foundation.py::test_framework_logging
tests/core/test_foundation.py::test_framework_logging_deprecated_debug_option
tests/core/test_foundation.py::test_framework_logging_deprecated_debug_option
  /build/source/cement/utils/misc.py:156: DeprecationWarning: App.Meta.framework_logging will be changed or removed in Cement v3.2.0. See: https://docs.builtoncement.com/release-information/deprecations#3.0.8-2
    deprecate(&#x27;3.0.8-2&#x27;)

tests/core/test_foundation.py: 5 warnings
tests/core/test_log.py: 1 warning
tests/ext/test_ext_colorlog.py: 1 warning
tests/ext/test_ext_logging.py: 3 warnings
  /build/source/cement/ext/ext_logging.py:382: DeprecationWarning: The FATAL logging facility is deprecated in favor of CRITICAL, and will be removed in future versions of Cement.. See: https://docs.builtoncement.com/release-information/deprecations#3.0.10-1
    deprecate(&#x27;3.0.10-1&#x27;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ext/test_ext_logging.py::test_clear_loggers - assert 0 == 1
FAILED tests/ext/test_ext_logging.py::test_clear_loggers_via_keyword - assert 2 == 1
========= 2 failed, 275 passed, 1 deselected, 1624 warnings in 18.73s ==========</pre>

python313Packages.kestra
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kestra
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;kestra&#x27; derivation has version &#x27;1.3.0&#x27; but .dist-info/METADATA specifies version &#x27;0.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.sendspin
<pre>adding &#x27;sendspin/tui/app.py&#x27;
adding &#x27;sendspin/tui/artwork.py&#x27;
adding &#x27;sendspin/tui/keyboard.py&#x27;
adding &#x27;sendspin/tui/ui.py&#x27;
adding &#x27;sendspin/tui/visualizer.py&#x27;
adding &#x27;sendspin-7.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;sendspin-7.5.0.dist-info/METADATA&#x27;
adding &#x27;sendspin-7.5.0.dist-info/WHEEL&#x27;
adding &#x27;sendspin-7.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/top_level.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built sendspin-7.5.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sendspin-7.5.0-cp313-cp313-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1</pre>

python313Packages.type-infer
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built type_infer-0.0.26-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/type_infer-0.0.26...OK
Repacking wheel as ./type_infer-0.0.26-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for type_infer-0.0.26-py3-none-any.whl
  - pandas&lt;3,&gt;=2 not satisfied by version 3.0.4</pre>

python314Packages.cement
<pre>    deprecate(&#x27;3.0.8-1&#x27;)

tests/core/test_foundation.py::test_framework_logging
tests/core/test_foundation.py::test_framework_logging_deprecated_debug_option
tests/core/test_foundation.py::test_framework_logging_deprecated_debug_option
  /build/source/cement/utils/misc.py:156: DeprecationWarning: App.Meta.framework_logging will be changed or removed in Cement v3.2.0. See: https://docs.builtoncement.com/release-information/deprecations#3.0.8-2
    deprecate(&#x27;3.0.8-2&#x27;)

tests/core/test_foundation.py: 5 warnings
tests/core/test_log.py: 1 warning
tests/ext/test_ext_colorlog.py: 1 warning
tests/ext/test_ext_logging.py: 3 warnings
  /build/source/cement/ext/ext_logging.py:382: DeprecationWarning: The FATAL logging facility is deprecated in favor of CRITICAL, and will be removed in future versions of Cement.. See: https://docs.builtoncement.com/release-information/deprecations#3.0.10-1
    deprecate(&#x27;3.0.10-1&#x27;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ext/test_ext_logging.py::test_clear_loggers - assert 0 == 1
FAILED tests/ext/test_ext_logging.py::test_clear_loggers_via_keyword - assert 2 == 1
========= 2 failed, 275 passed, 1 deselected, 1624 warnings in 19.50s ==========</pre>

python314Packages.sendspin
<pre>adding &#x27;sendspin/tui/app.py&#x27;
adding &#x27;sendspin/tui/artwork.py&#x27;
adding &#x27;sendspin/tui/keyboard.py&#x27;
adding &#x27;sendspin/tui/ui.py&#x27;
adding &#x27;sendspin/tui/visualizer.py&#x27;
adding &#x27;sendspin-7.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;sendspin-7.5.0.dist-info/METADATA&#x27;
adding &#x27;sendspin-7.5.0.dist-info/WHEEL&#x27;
adding &#x27;sendspin-7.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/top_level.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1</pre>
