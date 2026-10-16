From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airgradient: 0.10.0 -> 0.11.0
Date: Fri, 16 Oct 2026 19:58:14 +0000
Message-ID: <574952.c6223590146@nixpkgs.nixlore.dev>
In-Reply-To: <574952@nixpkgs.nixlore.dev>
References: <574952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574952#issuecomment-6223590146
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574952`
Commit: `4448eeaf8893e867be4ed0bb055ff3bb6b3b6780`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.airgradient

  ✅ 2 packages built:

- python314Packages.airgradient
- python313Packages.airgradient

---

tests.home-assistant-components.airgradient
<pre>2026-10-16 19:57:50.800 DEBUG    MainThread homeassistant.components.sensor:entity_platform.py:1178 Not adding entity Display brightness because it&#x27;s disabled
2026-10-16 19:57:50.800 DEBUG    MainThread homeassistant.loader:loader.py:1030 Component switch import took 0.000 seconds (loaded_executor=False)
2026-10-16 19:57:50.800 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-10-16 19:57:50.800 DEBUG    MainThread homeassistant.loader:loader.py:1219 Importing platforms for switch executor=[] loop=[&#x27;condition&#x27;, &#x27;trigger&#x27;] took 0.00s
2026-10-16 19:57:50.800 INFO     MainThread homeassistant.components.switch:entity_platform.py:484 Setting up airgradient.switch
2026-10-16 19:57:50.800 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new switch.airgradient entity: switch.airgradient_post_data_to_airgradient
--------------------------- snapshot report summary ----------------------------
4 snapshots failed. 146 snapshots passed. 24 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/airgradient/test_diagnostics.py::test_diagnostics_polling_instance - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/airgradient/test_diagnostics.py::test_v1_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/airgradient/test_select.py::test_all_entities[indoor] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/airgradient/test_sensor.py::test_all_entities[indoor] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/airgradient/test_update.py::test_all_entities - assert []
FAILED tests/components/airgradient/test_update.py::test_v1_update_uses_model - AssertionError: Expected get_latest_firmware_version to have been awaited o...
FAILED tests/components/airgradient/test_update.py::test_update_mechanism - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
FAILED tests/components/airgradient/test_update.py::test_update_errors - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;state&#x27;
========================= 8 failed, 79 passed in 4.48s =========================</pre>
