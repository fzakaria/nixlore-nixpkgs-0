From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serialx: 1.2.3 -> 1.5.0
Date: Mon, 27 Apr 2026 01:56:37 +0000
Message-ID: <513843.c4323695332@nixpkgs.nixlore.dev>
In-Reply-To: <513843@nixpkgs.nixlore.dev>
References: <513843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513843#issuecomment-4323695332
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513843`
Commit: `720e6f005771ef174fba3b43d4902b1e5b1cab85`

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
================== 100 passed, 2 warnings, 2 errors in 9.12s ===================</pre>
