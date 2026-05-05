From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiounifi: 89 -> 90
Date: Tue, 05 May 2026 06:37:46 +0000
Message-ID: <516736.c4377021174@nixpkgs.nixlore.dev>
In-Reply-To: <516736@nixpkgs.nixlore.dev>
References: <516736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516736#issuecomment-4377021174
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516736`
Commit: `1fa85eef71ecbcbfebc13981af89700602639909`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.unifi

  :white_check_mark: 4 packages built:

- python313Packages.aiounifi
- python313Packages.aiounifi.dist
- python314Packages.aiounifi
- python314Packages.aiounifi.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.unifi
<pre>2026-05-05 06:37:33.762 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.unifi entity: sensor.mock_name_clients
2026-05-05 06:37:33.762 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.unifi entity: sensor.mock_name_uptime
2026-05-05 06:37:33.762 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.unifi entity: sensor.mock_name_state
2026-05-05 06:37:33.763 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new update.unifi entity: update.mock_name
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
137 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/unifi/test_sensor.py::test_outlet_power_readings[device_payload0-dummy_usp_pdu_pro_outlet_2_outlet_power-73.827-changed_data0-123.45] - assert 12 == 13
FAILED tests/components/unifi/test_sensor.py::test_wan_monitor_latency_with_no_uptime[device_payload0] - assert 5 == 6
================== 2 failed, 148 passed, 2 warnings in 13.81s ==================</pre>
