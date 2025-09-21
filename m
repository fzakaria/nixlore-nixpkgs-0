From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiounifi: 86 -> 87
Date: Sun, 21 Sep 2025 08:09:19 +0000
Message-ID: <444892.c3315689934@nixpkgs.nixlore.dev>
In-Reply-To: <444892@nixpkgs.nixlore.dev>
References: <444892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444892#issuecomment-3315689934
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444892`
Commit: `465e72ba74925b7cb9cafbbfc94b67a207991d2f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.unifi

  :white_check_mark: 4 packages built:

- python312Packages.aiounifi
- python312Packages.aiounifi.dist
- python313Packages.aiounifi
- python313Packages.aiounifi.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.unifi
<pre>INFO:homeassistant.config_entries:Reloading configuration entries because disabled_by changed in entity registry: 1
INFO:homeassistant.components.button:Setting up unifi.button
INFO:homeassistant.components.device_tracker:Setting up unifi.device_tracker
INFO:homeassistant.components.image:Setting up unifi.image
INFO:homeassistant.components.sensor:Setting up unifi.sensor
INFO:homeassistant.components.switch:Setting up unifi.switch
INFO:homeassistant.components.update:Setting up unifi.update
------------------------------ Captured log call -------------------------------
2025-09-21 07:59:19.654 INFO     MainThread homeassistant.config_entries:config_entries.py:3760 Reloading configuration entries because disabled_by changed in entity registry: 1
2025-09-21 07:59:19.661 INFO     MainThread homeassistant.components.button:entity_platform.py:436 Setting up unifi.button
2025-09-21 07:59:19.662 INFO     MainThread homeassistant.components.device_tracker:entity_platform.py:436 Setting up unifi.device_tracker
2025-09-21 07:59:19.662 INFO     MainThread homeassistant.components.image:entity_platform.py:436 Setting up unifi.image
2025-09-21 07:59:19.663 INFO     MainThread homeassistant.components.sensor:entity_platform.py:436 Setting up unifi.sensor
2025-09-21 07:59:19.663 INFO     MainThread homeassistant.components.switch:entity_platform.py:436 Setting up unifi.switch
2025-09-21 07:59:19.663 INFO     MainThread homeassistant.components.update:entity_platform.py:436 Setting up unifi.update
--------------------------- snapshot report summary ----------------------------
133 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/unifi/test_switch.py::test_port_control_switches[device_payload0] - AssertionError: assert {'port_overri..._id': '1a1'}]} == {'port_overri..._i...
======================== 1 failed, 133 passed in 6.52s =========================</pre>
