From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-overseerr: 0.9.0 -> 0.10.0
Date: Thu, 05 Nov 2026 09:04:14 +0000
Message-ID: <583525.c6654010533@nixpkgs.nixlore.dev>
In-Reply-To: <583525@nixpkgs.nixlore.dev>
References: <583525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583525#issuecomment-6654010533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583525`
Commit: `d5385da83665cbdde1cae94cb956ce9593129825`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.overseerr

  ✅ 2 packages built:

- python314Packages.python-overseerr
- python313Packages.python-overseerr

---

tests.home-assistant-components.overseerr
<pre>2026-11-05 09:04:04.464 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-11-05 09:04:04.464 INFO     MainThread homeassistant.components.sensor:entity_platform.py:484 Setting up overseerr.sensor
2026-11-05 09:04:04.465 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_total_requests
2026-11-05 09:04:04.465 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_movie_requests
2026-11-05 09:04:04.465 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_tv_requests
2026-11-05 09:04:04.465 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_pending_requests
2026-11-05 09:04:04.465 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_declined_requests
2026-11-05 09:04:04.465 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_processing_requests
2026-11-05 09:04:04.466 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_available_requests
2026-11-05 09:04:04.466 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_total_issues
2026-11-05 09:04:04.466 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_open_issues
2026-11-05 09:04:04.466 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_closed_issues
2026-11-05 09:04:04.467 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_video_issues
2026-11-05 09:04:04.467 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_audio_issues
2026-11-05 09:04:04.467 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new sensor.overseerr entity: sensor.overseerr_subtitle_issues
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 31 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/overseerr/test_services.py::test_service_get_requests - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 65 passed in 2.66s =========================</pre>
