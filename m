From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.zha: 1.1.2 -> 1.3.0
Date: Fri, 01 May 2026 21:29:15 +0000
Message-ID: <515610.c4361732496@nixpkgs.nixlore.dev>
In-Reply-To: <515610@nixpkgs.nixlore.dev>
References: <515610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515610#issuecomment-4361732496
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515610`
Commit: `d4a5d9d6e484cba436dd2d587668e87b86fc87b1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.otbr

  :white_check_mark: 59 packages built:

- home-assistant-custom-components.xiaomi_gateway3
- mew
- python313Packages.bellows
- python313Packages.bellows.dist
- python313Packages.serialx
- python313Packages.serialx.dist
- python313Packages.universal-silabs-flasher
- python313Packages.universal-silabs-flasher.dist
- python313Packages.zha
- python313Packages.zha-quirks
- python313Packages.zha-quirks.dist
- python313Packages.zha.dist
- python313Packages.zigpy
- python313Packages.zigpy-cc
- python313Packages.zigpy-cc.dist
- python313Packages.zigpy-deconz
- python313Packages.zigpy-deconz.dist
- python313Packages.zigpy-xbee
- python313Packages.zigpy-xbee.dist
- python313Packages.zigpy-zboss
- python313Packages.zigpy-zboss.dist
- python313Packages.zigpy-zigate
- python313Packages.zigpy-zigate.dist
- python313Packages.zigpy-znp
- python313Packages.zigpy-znp.dist
- python313Packages.zigpy.dist
- python314Packages.bellows
- python314Packages.bellows.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- python314Packages.universal-silabs-flasher
- python314Packages.universal-silabs-flasher.dist
- python314Packages.zha
- python314Packages.zha-quirks
- python314Packages.zha-quirks.dist
- python314Packages.zha.dist
- python314Packages.zigpy
- python314Packages.zigpy-cc
- python314Packages.zigpy-cc.dist
- python314Packages.zigpy-deconz
- python314Packages.zigpy-deconz.dist
- python314Packages.zigpy-xbee
- python314Packages.zigpy-xbee.dist
- python314Packages.zigpy-zboss
- python314Packages.zigpy-zboss.dist
- python314Packages.zigpy-zigate
- python314Packages.zigpy-zigate.dist
- python314Packages.zigpy-znp
- python314Packages.zigpy-znp.dist
- python314Packages.zigpy.dist
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.zha
- zigpy-cli
- zigpy-cli.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.otbr
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_additional_entry - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_additional_entry_fail_get_address - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_router_not_setup - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_get_dataset_404 - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_yellow - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_sky_connect[/dev/serial/by-id/usb-Nabu_Casa_SkyConnect_v1.0_9e2adbd75b8beb119fe564a0f320645d-if00-port0-Home Assistant Connect ZBT-1 (Silicon Labs Multiprotocol)] - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_sky_connect[/dev/serial/by-id/usb-Nabu_Casa_Home_Assistant_Connect_ZBT-1_9e2adbd75b8beb119fe564a0f320645d-if00-port0-Home Assistant Connect ZBT-1 (Silicon Labs Multiprotocol)] - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_sky_connect[/dev/serial/by-id/usb-Nabu_Casa_ZBT-2_10B41DE58A94-if00-Home Assistant Connect ZBT-2 (Silicon Labs Multiprotocol)] - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_2x_addons - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_2x_addons_same_ext_address - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred_2 - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_404 - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_reload - AssertionError: No mock registered for GET http://core-openthread-border-ro...
================== 16 failed, 84 passed, 2 warnings in 8.21s ===================</pre>
