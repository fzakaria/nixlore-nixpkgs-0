From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyroute2: 0.9.5 -> 0.9.6
Date: Thu, 16 Apr 2026 16:21:14 +0000
Message-ID: <510642.c4261647613@nixpkgs.nixlore.dev>
In-Reply-To: <510642@nixpkgs.nixlore.dev>
References: <510642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510642#issuecomment-4261647613
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510642`
Commit: `59a5985718727d9dfca73ea6c63235ee780637f9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.otbr

  :white_check_mark: 26 packages built:

- handheld-daemon
- handheld-daemon.dist
- ifstate
- ifstate.dist
- knot-resolver-manager_6
- knot-resolver-manager_6.dist
- pulseaudio-dlna
- pulseaudio-dlna.dist
- python313Packages.aiodiscover
- python313Packages.aiodiscover.dist
- python313Packages.pyroute2
- python313Packages.pyroute2.dist
- python313Packages.unifi-discovery
- python313Packages.unifi-discovery.dist
- python314Packages.aiodiscover
- python314Packages.aiodiscover.dist
- python314Packages.pyroute2
- python314Packages.pyroute2.dist
- python314Packages.unifi-discovery
- python314Packages.unifi-discovery.dist
- tests.home-assistant-components.default_config
- tests.home-assistant-components.dhcp
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.thread
- tests.home-assistant-components.unifiprotect

---

Error logs: `x86_64-linux`

tests.home-assistant-components.otbr
<pre>    channel = await platform.async_get_channel(hass)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/otbr/silabs_multiprotocol.py&quot;, line 53, in async_get_otbr_data_wrapper
    data = config_entry.runtime_data
           ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AttributeError: &#x27;ConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
================== 100 passed, 2 warnings, 2 errors in 4.74s ===================</pre>
