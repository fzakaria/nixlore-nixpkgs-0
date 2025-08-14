From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.airos: 0.2.11 -> 0.4.3
Date: Thu, 14 Aug 2025 20:06:17 +0000
Message-ID: <433760.c3189732115@nixpkgs.nixlore.dev>
In-Reply-To: <433760@nixpkgs.nixlore.dev>
References: <433760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433760#issuecomment-3189732115
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433760`
Commit: `7b91a8dd3b1f2d6cba6963ec4904d00ea8b6753f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.airos

  :white_check_mark: 2 packages built:

- python313Packages.airos
- python313Packages.airos.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.airos
<pre>2025-08-14 20:06:14.798 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_cpu_load
2025-08-14 20:06:14.799 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_network_role
2025-08-14 20:06:14.799 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_wireless_frequency
2025-08-14 20:06:14.799 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_wireless_ssid
2025-08-14 20:06:14.800 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_antenna_gain
2025-08-14 20:06:14.800 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_throughput_transmit_actual
2025-08-14 20:06:14.800 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_throughput_receive_actual
2025-08-14 20:06:14.800 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_download_capacity
2025-08-14 20:06:14.801 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.airos entity: sensor.nanostation_5ac_ap_name_upload_capacity
2025-08-14 20:06:14.801 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded diagnostics from homeassistant.components.diagnostics
2025-08-14 20:06:14.802 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded http from homeassistant.components.http
2025-08-14 20:06:14.803 INFO     MainThread homeassistant.setup:setup.py:393 Setting up http
2025-08-14 20:06:14.810 WARNING  MainThread aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
2025-08-14 20:06:14.811 INFO     MainThread homeassistant.setup:setup.py:393 Setting up diagnostics
2025-08-14 20:06:14.957 INFO     MainThread aiohttp.access:web_log.py:214 127.0.0.1 [14/Aug/2025:20:06:14 +0000] "GET /api/diagnostics/config_entry/01K2N31CG38DQ35RHZX2FM4776 HTTP/1.1" 200 17100 "-" "Python/3.13 aiohttp/3.12.14"
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 18 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/airos/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 11 passed in 1.14s =========================</pre>
