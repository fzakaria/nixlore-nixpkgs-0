From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serialx: disable test that fails under load
Date: Sun, 21 Jun 2026 19:16:14 +0000
Message-ID: <533987.c4763018474@nixpkgs.nixlore.dev>
In-Reply-To: <533987@nixpkgs.nixlore.dev>
References: <533987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533987#issuecomment-4763018474
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533987`
Commit: `241b0a73cf526a3c13a4eb27ca5f37b7f83d43f8`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.bellows
- python313Packages.universal-silabs-flasher
- python313Packages.zha
- python313Packages.zha-quirks
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-deconz
- python313Packages.zigpy-xbee
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zigate
- python313Packages.zigpy-znp
- zigpy-cli

  :white_check_mark: 142 packages built:

- home-assistant-custom-components.xiaomi_gateway3
- python313Packages.aiorussound
- python313Packages.denon-rs232
- python313Packages.dsmr-parser
- python313Packages.lg-rs232-tv
- python313Packages.pysml
- python313Packages.serialx
- python313Packages.ultraheat-api
- python313Packages.upb-lib
- python313Packages.velbus-aio
- python314Packages.aiorussound
- python314Packages.bellows
- python314Packages.denon-rs232
- python314Packages.dsmr-parser
- python314Packages.lg-rs232-tv
- python314Packages.pysml
- python314Packages.serialx
- python314Packages.ultraheat-api
- python314Packages.universal-silabs-flasher
- python314Packages.upb-lib
- python314Packages.velbus-aio
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-deconz
- python314Packages.zigpy-xbee
- python314Packages.zigpy-zboss
- python314Packages.zigpy-zigate
- python314Packages.zigpy-znp
- tests.home-assistant-components.acaia
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.alexa
- tests.home-assistant-components.aranet
- tests.home-assistant-components.august
- tests.home-assistant-components.aurora_abb_powerone
- tests.home-assistant-components.automation
- tests.home-assistant-components.avea
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bthome
- tests.home-assistant-components.casper_glow
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.crownstone
- tests.home-assistant-components.default_config
- tests.home-assistant-components.denon_rs232
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.dsmr
- tests.home-assistant-components.edl21
- tests.home-assistant-components.enocean
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.esphome
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.eurotronic_cometblue
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.http
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.insteon
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.landisgyr_heat_meter
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.lg_tv_rs232
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.miele
- tests.home-assistant-components.moat
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.modem_callerid
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.oralb
- tests.home-assistant-components.otbr
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rachio
- tests.home-assistant-components.rainforest_raven
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.rfxtrx
- tests.home-assistant-components.route_b_smart_meter
- tests.home-assistant-components.russound_rio
- tests.home-assistant-components.ruuvi_gateway
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.script
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.shelly
- tests.home-assistant-components.snooz
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.teleinfo
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.togrill
- tests.home-assistant-components.toon
- tests.home-assistant-components.upb
- tests.home-assistant-components.usb
- tests.home-assistant-components.velbus
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yale
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.yolink
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js

---

python313Packages.zigpy
<pre>&gt;       assert len(mock_scan.mock_calls) == 3
E       AssertionError: assert 4 == 3
E        +  where 4 = len([call(None), call(None), call(None), call(None)])
E        +    where [call(None), call(None), call(None), call(None)] = &lt;AsyncMock name=&#x27;_scan&#x27; id=&#x27;140737262694624&#x27;&gt;.mock_calls

tests/test_topology.py:419: AssertionError
------------------------------ Captured log setup ------------------------------
DEBUG    zigpy.ota:__init__.py:464 Registering new OTA provider: ZigpyOtaProvider(url=&#x27;https://raw.githubusercontent.com/zigpy/zigpy-ota/release/version/stable.json&#x27;, channel=&#x27;stable&#x27;, manufacturer_ids=())
DEBUG    zigpy.ota:__init__.py:464 Registering new OTA provider: Ledvance(url=&#x27;https://api.update.ledvance.com/v1/zigbee/firmwares&#x27;, manufacturer_ids=(4489, 4364))
DEBUG    zigpy.ota:__init__.py:464 Registering new OTA provider: Sonoff(url=None, manufacturer_ids=(4742,))
DEBUG    asyncio:selector_events.py:64 Using selector: EpollSelector
------------------------------ Captured log call -------------------------------
DEBUG    zigpy.topology:topology.py:72 Starting scheduled neighbor scan
DEBUG    zigpy.topology:topology.py:89 Cancelling old scanning task
DEBUG    zigpy.topology:topology.py:79 Topology scan cancelled
DEBUG    zigpy.topology:topology.py:72 Starting scheduled neighbor scan
DEBUG    zigpy.topology:topology.py:79 Topology scan cancelled
=========================== short test summary info ============================
FAILED tests/test_topology.py::test_periodic_scan_priority - AssertionError: assert 4 == 3
================ 1 failed, 983 passed, 70 deselected in 44.82s =================</pre>

---

### Notes

Build failures due to a timing-sensitive test in `python3Packages.zigpy`, see #533992
