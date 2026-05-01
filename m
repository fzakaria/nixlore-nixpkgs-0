From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-python-client: 0.4.3 -> 0.6.4
Date: Fri, 01 May 2026 10:50:54 +0000
Message-ID: <515370.c4358961777@nixpkgs.nixlore.dev>
In-Reply-To: <515370@nixpkgs.nixlore.dev>
References: <515370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515370#issuecomment-4358961777
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515370`
Commit: `f12ca3c4909199bb7ca33dbc76ef0d6c6d7cc62e`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.yandex-station
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.matter

  :white_check_mark: 48 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.waste_collection_schedule
- home-assistant.dist
- python313Packages.matter-python-client
- python313Packages.matter-python-client.dist
- python314Packages.homeassistant-stubs
- python314Packages.homeassistant-stubs.dist
- python314Packages.matter-python-client
- python314Packages.matter-python-client.dist
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.miele
- tests.home-assistant-components.mobile_app
- tests.home-assistant-components.netatmo
- tests.home-assistant-components.onedrive
- tests.home-assistant-components.onedrive_for_business
- tests.home-assistant-components.overseerr
- tests.home-assistant-components.owntracks
- tests.home-assistant-components.plaato
- tests.home-assistant-components.rachio
- tests.home-assistant-components.script
- tests.home-assistant-components.toon
- tests.home-assistant-components.watts
- tests.home-assistant-components.withings
- tests.home-assistant-components.yolink

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mypyllant
<pre>  File &quot;/nix/store/i53k5a9kngmi9mrjc82mpb8qzh977xqj-homeassistant-2026.4.4/lib/python3.14/site-packages/homeassistant/core.py&quot;, line 902, in async_run_hass_job
    hassjob.target(*args)
    ~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/i53k5a9kngmi9mrjc82mpb8qzh977xqj-homeassistant-2026.4.4/lib/python3.14/site-packages/homeassistant/helpers/entity_registry.py&quot;, line 1628, in async_device_modified
    entities = async_entries_for_device(
        self, event.data[&quot;device_id&quot;], include_disabled_entities=True
    )
  File &quot;/nix/store/i53k5a9kngmi9mrjc82mpb8qzh977xqj-homeassistant-2026.4.4/lib/python3.14/site-packages/homeassistant/helpers/entity_registry.py&quot;, line 2262, in async_entries_for_device
    return registry.entities.get_entries_for_device_id(
           ^^^^^^^^^^^^^^^^^
AttributeError: &#x27;EntityRegistry&#x27; object has no attribute &#x27;entities&#x27;
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new water_heater.mypyllant entity: water_heater.a82209a6c2b941c095f4776b125c1b3e0833deaf_domestic_hot_water_0
INFO     homeassistant.setup:setup.py:393 Setting up calendar
INFO     homeassistant.components.calendar:entity_platform.py:440 Setting up mypyllant.calendar
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new calendar.mypyllant entity: calendar.a82209a6c2b941c095f4776b125c1b3e0833deaf_domestic_hot_water_0
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new calendar.mypyllant entity: calendar.a82209a6c2b941c095f4776b125c1b3e0833deaf_domestic_hot_water_0_circulating_water_in_a82209a6c2b941c095f4776b125c1b3e0833deaf_domestic_hot_water_0
=========================== short test summary info ============================
ERROR tests/test_services.py::test_service_export[test_data3] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;general&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data3] - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;general&#x27;
================== 315 passed, 16 skipped, 2 errors in 34.26s ==================</pre>

home-assistant-custom-components.yandex-station
<pre>            &quot;xy_color&quot;: None,
        }
E       AssertionError: assert {&#x27;min_color_t...re.EFFECT: 4&gt;} == {&#x27;brightness&#x27;...n&#x27;: None, ...}
E
E         Omitting 13 identical items, use -vv to show
E         Right contains 3 more items:
E         {&#x27;color_temp&#x27;: None, &#x27;max_mireds&#x27;: 370, &#x27;min_mireds&#x27;: 153}
E         Use -v to get more diff

tests/test_light.py:840: AssertionError
=============================== warnings summary ===============================
../../nix/store/i53k5a9kngmi9mrjc82mpb8qzh977xqj-homeassistant-2026.4.4/lib/python3.14/site-packages/homeassistant/components/http/__init__.py:350
  /nix/store/i53k5a9kngmi9mrjc82mpb8qzh977xqj-homeassistant-2026.4.4/lib/python3.14/site-packages/homeassistant/components/http/__init__.py:350: DeprecationWarning: Inheritance class HomeAssistantApplication from web.Application is discouraged
    class HomeAssistantApplication(web.Application):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_light.py::test_issue465 - AssertionError: assert {&#x27;brightness&#x27;...t&#x27;: None, ...} == {&#x27;brightness&#x27;...n&#x27;...
FAILED tests/test_light.py::test_strip - AssertionError: assert {&#x27;min_color_t...re.EFFECT: 4&gt;} == {&#x27;brightness&#x27;...n&#x27;...
============ 2 failed, 48 passed, 2 deselected, 1 warning in 2.12s =============</pre>

tests.home-assistant-components.google_assistant
<pre>        async_setup_entry = &lt;function async_setup_entry at 0x7fff602f9430&gt;
        callback   = &lt;function callback at 0x7ffff2e75f30&gt;
        clusters   = &lt;module &#x27;chip.clusters.Objects&#x27; from &#x27;/nix/store/kb5ik9z4j1lybjivsbi32d5adlrk5xw2-python3.14-matter-python-client-0.6.4/lib/python3.14/site-packages/chip/clusters/Objects.py&#x27;&gt;
        dataclass  = &lt;function dataclass at 0x7ffff70cc3b0&gt;
        device_types = &lt;module &#x27;matter_server.client.models.device_types&#x27; from &#x27;/nix/store/kb5ik9z4j1lybjivsbi32d5adlrk5xw2-python3.14-matter-python-client-0.6.4/lib/python3.14/site-packages/matter_server/client/models/device_types.py&#x27;&gt;
        get_matter = &lt;function get_matter at 0x7fff603a7c10&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/google_assistant/test_helpers.py - AttributeError: module &#x27;matter_server.client.models.device_types&#x27; has no at...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 1 error in 10.04s =========================</pre>

tests.home-assistant-components.matter
<pre>        device_types = &lt;module &#x27;matter_server.client.models.device_types&#x27; from &#x27;/nix/store/kb5ik9z4j1lybjivsbi32d5adlrk5xw2-python3.14-matter-python-client-0.6.4/lib/python3.14/site-packages/matter_server/client/models/device_types.py&#x27;&gt;
        get_matter = &lt;function get_matter at 0x7fffeb814670&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/matter/test_adapter.py - AttributeError: module &#x27;matter_server.client.models.device_types&#x27; has no at...
ERROR tests/components/matter/test_api.py - AttributeError: module &#x27;matter_server.client.models.device_types&#x27; has no at...
ERROR tests/components/matter/test_diagnostics.py - AttributeError: module &#x27;matter_server.client.models.device_types&#x27; has no at...
ERROR tests/components/matter/test_update.py - AttributeError: module &#x27;matter_server.client.models.device_types&#x27; has no at...
ERROR tests/components/matter/test_water_heater.py - AttributeError: module &#x27;matter_server.client.models.device_types&#x27; has no at...
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 5 errors in 6.68s =========================</pre>
