From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocomelit: 2.0.2 -> 2.0.3
Date: Thu, 30 Apr 2026 22:35:01 +0000
Message-ID: <515181.c4356620782@nixpkgs.nixlore.dev>
In-Reply-To: <515181@nixpkgs.nixlore.dev>
References: <515181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515181#issuecomment-4356620782
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515181`
Commit: `32f213e7b831bfa81e4ec4e9fc810dc28e6d3200`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.comelit

  :white_check_mark: 4 packages built:

- python313Packages.aiocomelit
- python313Packages.aiocomelit.dist
- python314Packages.aiocomelit
- python314Packages.aiocomelit.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.comelit
<pre>        translation_domain=domain, translation_key=&quot;invalid_clima_data&quot;
    )
homeassistant.exceptions.HomeAssistantError: invalid_clima_data
2026-04-30 22:34:51.567 WARNING  MainThread asyncio:base_events.py:2041 Executing &lt;Task pending name=&#x27;Task-2841&#x27; coro=&lt;test_humidifier_data_update_bad_data() running at /build/source/tests/components/comelit/test_humidifier.py:159&gt; cb=[_run_until_complete_cb() at /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/runners.py:109&gt; took 5.000 seconds
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
16 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/comelit/test_climate.py::test_climate_data_update_bad_data - homeassistant.exceptions.HomeAssistantError: invalid_clima_data
ERROR tests/components/comelit/test_humidifier.py::test_humidifier_data_update_bad_data - homeassistant.exceptions.HomeAssistantError: invalid_clima_data
================== 89 passed, 2 warnings, 2 errors in 10.67s ===================</pre>
