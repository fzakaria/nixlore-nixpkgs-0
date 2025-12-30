From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-bsblan: 3.1.1 -> 3.1.4
Date: Tue, 30 Dec 2025 09:05:57 +0000
Message-ID: <475034.c3698728267@nixpkgs.nixlore.dev>
In-Reply-To: <475034@nixpkgs.nixlore.dev>
References: <475034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475034#issuecomment-3698728267
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475034`
Commit: `7e65d48f1beb1bcdc4e75c5b18879996606404fc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.bsblan

  :white_check_mark: 4 packages built:

- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python313Packages.python-bsblan
- python313Packages.python-bsblan.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.bsblan
<pre>INFO:homeassistant.components.water_heater:Setting up bsblan.water_heater
INFO:homeassistant.helpers.entity_registry:Registered new water_heater.bsblan entity: water_heater.bsb_lan
------------------------------ Captured log call -------------------------------
2025-12-30 09:05:48.838 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded bsblan from homeassistant.components.bsblan
2025-12-30 09:05:48.840 INFO     MainThread homeassistant.setup:setup.py:393 Setting up bsblan
2025-12-30 09:05:48.844 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded water_heater from homeassistant.components.water_heater
2025-12-30 09:05:48.846 INFO     MainThread homeassistant.setup:setup.py:393 Setting up water_heater
2025-12-30 09:05:48.847 INFO     MainThread homeassistant.components.water_heater:entity_platform.py:436 Setting up bsblan.water_heater
2025-12-30 09:05:48.848 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new water_heater.bsblan entity: water_heater.bsb_lan
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 10 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/bsblan/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/bsblan/test_water_heater.py::test_set_operation_mode[eco-Eco] - TypeError: missing a required argument: &#x27;params&#x27;
FAILED tests/components/bsblan/test_water_heater.py::test_set_operation_mode[off-Off] - TypeError: missing a required argument: &#x27;params&#x27;
FAILED tests/components/bsblan/test_water_heater.py::test_set_operation_mode[on-On] - TypeError: missing a required argument: &#x27;params&#x27;
FAILED tests/components/bsblan/test_water_heater.py::test_set_temperature - TypeError: missing a required argument: &#x27;params&#x27;
FAILED tests/components/bsblan/test_water_heater.py::test_set_temperature_failure - TypeError: missing a required argument: &#x27;params&#x27;
FAILED tests/components/bsblan/test_water_heater.py::test_operation_mode_error - TypeError: missing a required argument: &#x27;params&#x27;
========================= 7 failed, 61 passed in 7.88s =========================</pre>
