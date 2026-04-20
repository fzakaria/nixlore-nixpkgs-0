From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: 0.46.2 -> 0.47.0
Date: Mon, 20 Apr 2026 23:53:36 +0000
Message-ID: <511914.c4284998327@nixpkgs.nixlore.dev>
In-Reply-To: <511914@nixpkgs.nixlore.dev>
References: <511914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511914#issuecomment-4284998327
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511914`
Commit: `c5a067510907642055a47d97359f2395ae95c9bf`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.sonos
- tests.home-assistant-components.upnp

  :white_check_mark: 39 packages built:

- home-assistant-custom-components.homematicip_local
- music-assistant
- music-assistant.dist
- python313Packages.async-upnp-client
- python313Packages.async-upnp-client.dist
- python313Packages.devialet
- python313Packages.devialet.dist
- python313Packages.openhomedevice
- python313Packages.openhomedevice.dist
- python313Packages.python-linkplay
- python313Packages.python-linkplay.dist
- python313Packages.python-songpal
- python313Packages.python-songpal.dist
- python313Packages.wiim
- python313Packages.wiim.dist
- python314Packages.async-upnp-client
- python314Packages.async-upnp-client.dist
- python314Packages.devialet
- python314Packages.devialet.dist
- python314Packages.openhomedevice
- python314Packages.openhomedevice.dist
- python314Packages.python-linkplay
- python314Packages.python-linkplay.dist
- python314Packages.python-songpal
- python314Packages.python-songpal.dist
- python314Packages.wiim
- python314Packages.wiim.dist
- tests.home-assistant-components.default_config
- tests.home-assistant-components.devialet
- tests.home-assistant-components.dlna_dmr
- tests.home-assistant-components.dlna_dms
- tests.home-assistant-components.linkplay
- tests.home-assistant-components.openhome
- tests.home-assistant-components.samsungtv
- tests.home-assistant-components.songpal
- tests.home-assistant-components.ssdp
- tests.home-assistant-components.wiim
- tests.home-assistant-components.yamaha_musiccast
- tests.home-assistant-components.yeelight

---

Error logs: `x86_64-linux`

tests.home-assistant-components.sonos
<pre>2026-04-20 23:51:54.129 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new switch.sonos entity: switch.zone_a_surround_enabled
2026-04-20 23:51:54.130 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new switch.sonos entity: switch.zone_a_status_light
2026-04-20 23:51:54.130 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new media_player.sonos entity: media_player.zone_a
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 20 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/sonos/test_media_player.py::test_entity_basic - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/sonos/test_repairs.py::test_subscription_repair_issues - AssertionError: assert not IssueEntry(active=True, breaks_in_ha_version=Non...
FAILED tests/components/sonos/test_speaker.py::test_zgs_event_group_speakers - AssertionError: assert [None] == [&#x27;media_player.living_room&#x27;]
================== 3 failed, 159 passed, 2 warnings in 34.71s ==================</pre>

tests.home-assistant-components.upnp
<pre>ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_non_igd_device - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_no_mac_address - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_discovery_changed_udn_match_mac - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_discovery_changed_udn_match_host - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_discovery_changed_udn_but_st_differs - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_discovery_changed_location - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_discovery_ignored_entry - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_discovery_changed_udn_ignored_entry - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_user - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_user_no_discovery - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_flow_ssdp_with_mismatched_udn - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_config_flow.py::test_options_flow - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_init.py::test_async_setup_entry_default - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_init.py::test_async_setup_entry_default_no_mac_address - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_init.py::test_async_setup_entry_multi_location - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_init.py::test_async_setup_udn_mismatch - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_init.py::test_async_setup_entry_force_poll - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_init.py::test_async_setup_entry_force_poll_subscribe_error - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
ERROR tests/components/upnp/test_sensor.py::test_upnp_sensors - TypeError: IgdState.__new__() missing 4 required positional arguments: &#x27;kib...
======================== 2 warnings, 23 errors in 3.92s ========================</pre>
