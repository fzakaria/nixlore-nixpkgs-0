From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matter-server: fix fetching of PAA certificates from DCL
Date: Sun, 15 Mar 2026 23:01:47 +0000
Message-ID: <499926.c4064114268@nixpkgs.nixlore.dev>
In-Reply-To: <499926@nixpkgs.nixlore.dev>
References: <499926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499926#issuecomment-4064114268
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499926`
Commit: `53cb54ba4c069983b3b807c25e89783455a30855`

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.watts

  :white_check_mark: 51 packages built:

- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- nixpkgs-manual
- python-matter-server
- python-matter-server.dist
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.matter
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yale
- tests.home-assistant-component-tests.yolink

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.watts
<pre>  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 1532, in _async_init
    result = await self._async_handle_step(flow, flow.init_step, data)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/components/conftest.py&quot;, line 998, in _flow_manager_async_handle_step
    result = await _original_flow_manager_async_handle_step(self, flow, *args)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/data_entry_flow.py&quot;, line 479, in _async_handle_step
    self._raise_if_step_does_not_exist(flow, step_id)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/data_entry_flow.py&quot;, line 572, in _raise_if_step_does_not_exist
    raise UnknownStep(
        f&quot;Handler {flow.__class__.__name__} doesn&#x27;t support step {step_id}&quot;
    )
homeassistant.data_entry_flow.UnknownStep: Handler OAuth2FlowHandler doesn&#x27;t support step reauth
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/watts/test_init.py::test_setup_entry_auth_failed - homeassistant.data_entry_flow.UnknownStep: Handler OAuth2FlowHandler doesn&#x27;...
ERROR tests/components/watts/test_init.py::test_setup_entry_discover_devices_errors[exception0-ConfigEntryState.SETUP_ERROR] - homeassistant.data_entry_flow.UnknownStep: Handler OAuth2FlowHandler doesn&#x27;...
======================== 29 passed, 2 errors in 20.46s =========================</pre>
