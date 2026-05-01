From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pythonkuma: 0.5.0 -> 0.5.1
Date: Fri, 01 May 2026 10:51:49 +0000
Message-ID: <515365.c4358964393@nixpkgs.nixlore.dev>
In-Reply-To: <515365@nixpkgs.nixlore.dev>
References: <515365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515365#issuecomment-4358964393
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515365`
Commit: `8fc768544ca0710428750e89106b36035b7e4adb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.uptime_kuma

  :white_check_mark: 4 packages built:

- python313Packages.pythonkuma
- python313Packages.pythonkuma.dist
- python314Packages.pythonkuma
- python314Packages.pythonkuma.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.uptime_kuma
<pre>2026-05-01 10:51:39.174 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.uptime_kuma entity: sensor.monitor_1_tags
2026-05-01 10:51:39.175 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.uptime_kuma entity: sensor.monitor_2_tags
2026-05-01 10:51:39.175 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.uptime_kuma entity: sensor.monitor_3_tags
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 19 snapshots passed. 55 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/uptime_kuma/test_sensor.py::test_setup - AssertionError: assert [+ received] == [- snapshot]
=================== 1 failed, 37 passed, 2 warnings in 2.86s ===================</pre>
