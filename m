From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylamarzocco: 2.1.3 -> 2.2.2
Date: Thu, 27 Nov 2025 15:23:10 +0000
Message-ID: <465411.c3586432428@nixpkgs.nixlore.dev>
In-Reply-To: <465411@nixpkgs.nixlore.dev>
References: <465411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465411#issuecomment-3586432428
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465411`
Commit: `a01d305b639f84d9c3b2e4b665fd99c9056cf005`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.lamarzocco

  :white_check_mark: 4 packages built:

- python312Packages.pylamarzocco
- python312Packages.pylamarzocco.dist
- python313Packages.pylamarzocco
- python313Packages.pylamarzocco.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.lamarzocco
<pre>2025-11-27 15:22:58.097 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded lamarzocco from homeassistant.components.lamarzocco
2025-11-27 15:22:58.098 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2025-11-27 15:22:58.099 INFO     MainThread homeassistant.setup:setup.py:393 Setting up bluetooth_adapters
2025-11-27 15:22:58.099 INFO     MainThread homeassistant.setup:setup.py:393 Setting up lamarzocco
2025-11-27 15:22:58.101 ERROR    MainThread homeassistant.config_entries:config_entries.py:842 Error setting up entry My LaMarzocco for lamarzocco
Traceback (most recent call last):
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 761, in __async_setup_with_context
    result = await component.async_setup_entry(hass, self)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/lamarzocco/__init__.py&quot;, line 133, in async_setup_entry
    bluetooth_client = LaMarzoccoBluetoothClient(
        address_or_ble_device=entry.data[CONF_MAC],
        ble_token=token,
    )
TypeError: LaMarzoccoBluetoothClient.__init__() got an unexpected keyword argument &#x27;address_or_ble_device&#x27;
--------------------------- snapshot report summary ----------------------------
75 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/lamarzocco/test_init.py::test_bluetooth_is_set_from_discovery - AssertionError: assert 0 == 1
========================= 1 failed, 77 passed in 9.30s =========================</pre>
