From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-technove: 2.0.0 -> 2.1.0
Date: Thu, 16 Apr 2026 16:17:48 +0000
Message-ID: <510634.c4261624745@nixpkgs.nixlore.dev>
In-Reply-To: <510634@nixpkgs.nixlore.dev>
References: <510634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510634#issuecomment-4261624745
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510634`
Commit: `daf091f2bcf381199cd3de8269542fd977a47f1c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.technove

  :white_check_mark: 4 packages built:

- python313Packages.python-technove
- python313Packages.python-technove.dist
- python314Packages.python-technove
- python314Packages.python-technove.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.technove
<pre>2026-04-16 16:17:22.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.technove entity: sensor.technove_station_signal_strength
2026-04-16 16:17:22.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.technove entity: sensor.technove_station_wi_fi_network_name
2026-04-16 16:17:22.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.technove entity: sensor.technove_station_status
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 33 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/technove/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 36 passed, 2 warnings in 1.49s ===================</pre>
