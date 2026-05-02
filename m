From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serialx: 1.5.0 -> 1.6.0
Date: Sat, 02 May 2026 21:59:25 +0000
Message-ID: <515511.c4364809451@nixpkgs.nixlore.dev>
In-Reply-To: <515511@nixpkgs.nixlore.dev>
References: <515511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515511#issuecomment-4364809451
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515511`
Commit: `022e336b5c43d74b6b6c52b2c4149c1706a486ef`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.otbr

  :white_check_mark: 11 packages built:

- python313Packages.serialx
- python313Packages.serialx.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.zha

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
================== 16 failed, 84 passed, 2 warnings in 12.29s ==================</pre>
