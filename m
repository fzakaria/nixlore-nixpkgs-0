From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dacite: 1.9.2 -> 1.9.3
Date: Thu, 26 Nov 2026 08:44:09 +0000
Message-ID: <593365.c7186954636@nixpkgs.nixlore.dev>
In-Reply-To: <593365@nixpkgs.nixlore.dev>
References: <593365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593365#issuecomment-7186954636
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593365`
Commit: `4db02531c65295256e6df6c0cc6be357ad3990ee`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python313Packages.ydata-profiling
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.cloud

  ✅ 78 packages built:

- python313Packages.dacite
- python313Packages.deltachat2
- python313Packages.brother
- arcanechat-tui
- python313Packages.gios
- home-assistant-custom-components.homewhiz
- python313Packages.igloohome-api
- magika
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-core
- python313Packages.python-aidot
- python313Packages.pyintelliclima
- python313Packages.matter-python-client
- python313Packages.magika
- python313Packages.python-fx
- python314Packages.dacite
- python314Packages.deltachat2
- python314Packages.brother
- python313Packages.nettigo-air-monitor
- python-matter-server
- python314Packages.igloohome-api
- python314Packages.gios
- python313Packages.soundcloud-v2
- python313Packages.python-matter-server
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-core
- python314Packages.python-aidot
- python314Packages.magika
- python314Packages.nettigo-air-monitor
- python314Packages.pyintelliclima
- python314Packages.soundcloud-v2
- headroom
- python314Packages.matter-python-client
- markitdown
- markitdown-mcp
- python314Packages.python-matter-server
- adscan
- hindsight-api-slim
- python314Packages.markitdown
- tests.home-assistant-components.aidot
- python313Packages.markitdown
- tests.home-assistant-components.brother
- authentik
- tests.home-assistant-components.gios
- tests.home-assistant-components.igloohome
- tests.home-assistant-components.intelliclima
- tests.home-assistant-components.abrp
- tests.home-assistant-components.matter
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.monzo
- tests.home-assistant-components.nam
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.default_config
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.switchbot_cloud
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yolink
- tests.home-assistant-components.alexa
- tests.home-assistant-components.yale
- tests.home-assistant-components.august
- smbcrawler
- spotdl
- scdl
- tests.home-assistant-components.automation
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.loqed
- tests.home-assistant-components.cast
- convertx
- alpaca
- tests.home-assistant-components.http

---

Error logs: `x86_64-linux`

python313Packages.ydata-profiling
<pre>adding &#x27;ydata_profiling-4.18.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/METADATA&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/WHEEL&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/entry_points.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/top_level.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ydata_profiling-4.18.1-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ydata_profiling-4.18.1...OK
Repacking wheel as ./ydata_profiling-4.18.1-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ydata_profiling-4.18.1-py2.py3-none-any.whl
  - pandas!=1.4.0,&lt;3.0,&gt;1.5 not satisfied by version 3.0.4
  - visions&lt;0.8.2,&gt;=0.7.5 not satisfied by version 0.8.2</pre>

tests.home-assistant-components.onedrive
<pre>INFO:homeassistant.helpers.entity_registry:Registered new sensor.onedrive entity: sensor.my_drive_used_storage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.onedrive entity: sensor.my_drive_remaining_storage
INFO:homeassistant.helpers.entity_registry:Registered new sensor.onedrive entity: sensor.my_drive_drive_state
------------------------------ Captured log call -------------------------------
2026-11-26 07:37:45.509 INFO     MainThread homeassistant.setup:setup.py:389 Setting up onedrive
2026-11-26 07:37:45.511 INFO     SyncWorker_0 homeassistant.loader:loader.py:918 Loaded sensor from homeassistant.components.sensor
2026-11-26 07:37:45.512 INFO     MainThread homeassistant.setup:setup.py:389 Setting up sensor
2026-11-26 07:37:45.512 INFO     MainThread homeassistant.components.sensor:entity_platform.py:491 Setting up onedrive.sensor
2026-11-26 07:37:45.512 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_total_available_storage
2026-11-26 07:37:45.513 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_used_storage
2026-11-26 07:37:45.513 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_remaining_storage
2026-11-26 07:37:45.514 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.onedrive entity: sensor.my_drive_drive_state
--------------------------- snapshot report summary ----------------------------
10 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[critical-drive_almost_full-True] - Failed: Description not found for placeholder `name` in component.onedrive....
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[critical-drive_full-False] - Failed: Description not found for placeholder `name` in component.onedrive....
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[exceeded-drive_almost_full-False] - Failed: Description not found for placeholder `name` in component.onedrive....
ERROR tests/components/onedrive/test_init.py::test_data_cap_issues[exceeded-drive_full-True] - Failed: Description not found for placeholder `name` in component.onedrive....
========================= 97 passed, 4 errors in 4.48s =========================</pre>

tests.home-assistant-components.cloud
<pre>2026-11-26 07:37:46.639 DEBUG    MainThread homeassistant.components.backup:manager.py:609 Uploading backup test-backup to agent cloud.cloud as is
2026-11-26 07:37:46.639 DEBUG    MainThread homeassistant.components.backup:coordinator.py:65 Received backup event: UploadBackupEvent(manager_state=&lt;BackupManagerState.RECEIVE_BACKUP: &#x27;receive_backup&#x27;&gt;, agent_id=&#x27;cloud.cloud&#x27;, uploaded_bytes=0, total_bytes=14358124749)
2026-11-26 07:37:46.639 DEBUG    MainThread homeassistant.components.backup:update_coordinator.py:594 Finished fetching backup data in 0.000 seconds (success: True)
2026-11-26 07:37:46.639 ERROR    MainThread homeassistant.components.backup:manager.py:716 Upload failed for cloud.cloud: The backup size of 13.37GB is too large to be uploaded to Home Assistant Link
2026-11-26 07:37:46.640 DEBUG    MainThread homeassistant.components.backup:coordinator.py:65 Received backup event: ReceiveBackupEvent(manager_state=&lt;BackupManagerState.RECEIVE_BACKUP: &#x27;receive_backup&#x27;&gt;, reason=None, stage=None, state=&lt;ReceiveBackupState.COMPLETED: &#x27;completed&#x27;&gt;)
2026-11-26 07:37:46.640 DEBUG    MainThread homeassistant.components.backup:update_coordinator.py:594 Finished fetching backup data in 0.000 seconds (success: True)
2026-11-26 07:37:46.640 DEBUG    MainThread homeassistant.components.backup:manager.py:1509 Backup state: receive_backup -&gt; idle
2026-11-26 07:37:46.640 DEBUG    MainThread homeassistant.components.backup:coordinator.py:65 Received backup event: IdleEvent(manager_state=&lt;BackupManagerState.IDLE: &#x27;idle&#x27;&gt;)
2026-11-26 07:37:46.640 DEBUG    MainThread homeassistant.components.backup:update_coordinator.py:594 Finished fetching backup data in 0.000 seconds (success: True)
2026-11-26 07:37:46.640 INFO     MainThread aiohttp.access:web_log.py:229 127.0.0.1 [26/Nov/2026:07:37:46 +0000] &quot;POST /api/backup/upload?agent_id=cloud.cloud HTTP/1.1&quot; 201 242 &quot;-&quot; &quot;Python/3.14 aiohttp/3.14.5&quot;
2026-11-26 07:37:46.641 DEBUG    MainThread homeassistant.helpers.storage:storage.py:651 Writing data for backup to /build/source/tests/testing_config/.storage/backup
--------------------------- Captured stderr teardown ---------------------------
WARNING:pytest_homeassistant.plugins:Lingering timer after test &lt;TimerHandle when=113976.441228527 _run_async_call_action(&lt;HomeAssistant STOPPED&gt;, &lt;Job cloud startup repairs HassJobType.Coroutinefunction &lt;function async_setup.&lt;locals&gt;.async_startup_repairs at 0x7fffcdaebcc0&gt;&gt;) at /build/source/homeassistant/helpers/event.py:1413 created at /build/source/homeassistant/helpers/event.py:1458&gt;
---------------------------- Captured log teardown -----------------------------
2026-11-26 07:37:46.727 WARNING  MainThread pytest_homeassistant.plugins:plugins.py:484 Lingering timer after test &lt;TimerHandle when=113976.441228527 _run_async_call_action(&lt;HomeAssistant STOPPED&gt;, &lt;Job cloud startup repairs HassJobType.Coroutinefunction &lt;function async_setup.&lt;locals&gt;.async_startup_repairs at 0x7fffcdaebcc0&gt;&gt;) at /build/source/homeassistant/helpers/event.py:1413 created at /build/source/homeassistant/helpers/event.py:1458&gt;
--------------------------- snapshot report summary ----------------------------
19 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/cloud/test_backup.py::test_agents_upload_fail_non_retryable[side_effect0-The backup size of 13.37GB is too large to be uploaded to Home Assistant Cloud] - AssertionError: assert &#x27;The backup size of 13.37GB is too large to be uploa...
======================== 1 failed, 533 passed in 27.14s ========================</pre>
