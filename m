From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioshelly: 13.17.0 -> 13.21.0
Date: Wed, 26 Nov 2025 20:24:41 +0000
Message-ID: <464836.c3583096166@nixpkgs.nixlore.dev>
In-Reply-To: <464836@nixpkgs.nixlore.dev>
References: <464836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464836#issuecomment-3583096166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464836`
Commit: `0003374b91a286897428374b1712666509e588c6`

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
<pre>    flow, result = await self._async_init(flow_id, handler, context, data)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 1502, in _async_init
    flow = await self.async_create_flow(handler, context=context, data=data)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 1724, in async_create_flow
    handler = await _async_get_flow_handler(
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        self.hass, handler_key, self._hass_config
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 3990, in _async_get_flow_handler
    await _load_integration(hass, domain, hass_config)
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 3976, in _load_integration
    raise data_entry_flow.UnknownHandler from err
homeassistant.data_entry_flow.UnknownHandler
=========================== short test summary info ============================
ERROR tests/components/mopeka/test_sensor.py::test_sensors_poor_signal - homeassistant.data_entry_flow.UnknownHandler
========================= 14 passed, 1 error in 3.42s ==========================</pre>
