From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aiohue: 4.8.0 -> 4.8.1
Date: Sun, 01 Feb 2026 01:44:01 +0000
Message-ID: <485788.c3830045139@nixpkgs.nixlore.dev>
In-Reply-To: <485788@nixpkgs.nixlore.dev>
References: <485788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485788#issuecomment-3830045139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485788`
Commit: `9fdfdd488a0e31f37bf68893f175202b49e9d111`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.mitsubishi

  :white_check_mark: 24 packages built:

- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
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
- python313Packages.aiohue
- python313Packages.aiohue.dist
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python314Packages.aiohue
- python314Packages.aiohue.dist
- tests.home-assistant-component-tests.hue

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mitsubishi
<pre>----------------------------- Captured stderr call -----------------------------
DEBUG:custom_components.mitsubishi.config_flow:Processing options step init: {&#x27;host&#x27;: &#x27;192.168.1.101&#x27;, &#x27;encryption_key&#x27;: &#x27;new_key&#x27;, &#x27;scan_interval&#x27;: 60, &#x27;admin_username&#x27;: &#x27;admin&#x27;, &#x27;admin_password&#x27;: &#x27;password&#x27;, &#x27;experimental_features&#x27;: True}
DEBUG:custom_components.mitsubishi.config_flow:Validating new configuration
DEBUG:custom_components.mitsubishi.config_flow:Validation successful for options
------------------------------ Captured log call -------------------------------
DEBUG    custom_components.mitsubishi.config_flow:config_flow.py:219 Processing options step init: {&#x27;host&#x27;: &#x27;192.168.1.101&#x27;, &#x27;encryption_key&#x27;: &#x27;new_key&#x27;, &#x27;scan_interval&#x27;: 60, &#x27;admin_username&#x27;: &#x27;admin&#x27;, &#x27;admin_password&#x27;: &#x27;password&#x27;, &#x27;experimental_features&#x27;: True}
DEBUG    custom_components.mitsubishi.config_flow:config_flow.py:225 Validating new configuration
DEBUG    custom_components.mitsubishi.config_flow:config_flow.py:227 Validation successful for options
--------------------------- Captured stderr teardown ---------------------------
DEBUG:homeassistant.core:Bus:Handling &lt;Event homeassistant_stop[L]&gt;
DEBUG:homeassistant.core:Bus:Handling &lt;Event homeassistant_final_write[L]&gt;
DEBUG:homeassistant.core:Bus:Handling &lt;Event homeassistant_close[L]&gt;
---------------------------- Captured log teardown -----------------------------
DEBUG    homeassistant.core:core.py:1510 Bus:Handling &lt;Event homeassistant_stop[L]&gt;
DEBUG    homeassistant.core:core.py:1510 Bus:Handling &lt;Event homeassistant_final_write[L]&gt;
DEBUG    homeassistant.core:core.py:1510 Bus:Handling &lt;Event homeassistant_close[L]&gt;
=========================== short test summary info ============================
FAILED tests/test_config_flow.py::TestOptionsFlow::test_options_flow_successful_update - AssertionError: assert {} == {&#x27;experimenta...tures&#x27;: False}
FAILED tests/test_config_flow.py::TestOptionsFlow::test_options_flow_with_experimental_features - AssertionError: assert {} == {&#x27;experimenta...or.room_temp&#x27;}
=================== 2 failed, 108 passed, 2 xfailed in 3.72s ===================</pre>
