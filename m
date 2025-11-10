From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioshelly: 13.15.0 -> 13.17.0
Date: Mon, 10 Nov 2025 16:52:51 +0000
Message-ID: <459896.c3512809824@nixpkgs.nixlore.dev>
In-Reply-To: <459896@nixpkgs.nixlore.dev>
References: <459896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459896#issuecomment-3512809824
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459896`
Commit: `791f5a8fc984a2527dffc262f71a6f369bdc93fb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.mopeka

  :white_check_mark: 53 packages built:

- home-assistant-component-tests.acaia
- home-assistant-component-tests.airthings_ble
- home-assistant-component-tests.aranet
- home-assistant-component-tests.bluemaestro
- home-assistant-component-tests.bluetooth_adapters
- home-assistant-component-tests.bluetooth_le_tracker
- home-assistant-component-tests.bthome
- home-assistant-component-tests.dormakaba_dkey
- home-assistant-component-tests.eq3btsmart
- home-assistant-component-tests.eufylife_ble
- home-assistant-component-tests.fjaraskupan
- home-assistant-component-tests.gardena_bluetooth
- home-assistant-component-tests.govee_ble
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.husqvarna_automower_ble
- home-assistant-component-tests.ibeacon
- home-assistant-component-tests.idasen_desk
- home-assistant-component-tests.improv_ble
- home-assistant-component-tests.inkbird
- home-assistant-component-tests.iron_os
- home-assistant-component-tests.kegtron
- home-assistant-component-tests.keymitt_ble
- home-assistant-component-tests.kulersky
- home-assistant-component-tests.lamarzocco
- home-assistant-component-tests.ld2410_ble
- home-assistant-component-tests.leaone
- home-assistant-component-tests.led_ble
- home-assistant-component-tests.medcom_ble
- home-assistant-component-tests.melnor
- home-assistant-component-tests.moat
- home-assistant-component-tests.motionblinds_ble
- home-assistant-component-tests.oralb
- home-assistant-component-tests.private_ble_device
- home-assistant-component-tests.probe_plus
- home-assistant-component-tests.qingping
- home-assistant-component-tests.rapt_ble
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sensirion_ble
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.shelly
- home-assistant-component-tests.snooz
- home-assistant-component-tests.switchbot
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.yalexs_ble
- home-assistant-component-tests.zeroconf
- python312Packages.aioshelly
- python312Packages.aioshelly.dist
- python313Packages.aioshelly
- python313Packages.aioshelly.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.mopeka
<pre>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        self.hass, handler_key, self._hass_config
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 3988, in _async_get_flow_handler
    await _load_integration(hass, domain, hass_config)
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 3974, in _load_integration
    raise data_entry_flow.UnknownHandler from err
homeassistant.data_entry_flow.UnknownHandler
=============================== warnings summary ===============================
../../nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: asyncio_debug

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/mopeka/test_sensor.py::test_sensors_unusable_signal - homeassistant.data_entry_flow.UnknownHandler
==================== 14 passed, 1 warning, 1 error in 2.96s ====================</pre>
