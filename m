From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matter-python-client: 0.4.3 -> 0.6.4
Date: Wed, 06 May 2026 17:54:50 +0000
Message-ID: <515370.c4390635318@nixpkgs.nixlore.dev>
In-Reply-To: <515370@nixpkgs.nixlore.dev>
References: <515370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515370#issuecomment-4390635318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515370`
Commit: `f12ca3c4909199bb7ca33dbc76ef0d6c6d7cc62e`

---
### `x86_64-linux`

  :x: 27 packages failed to build:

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
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- python314Packages.homeassistant-stubs
- python314Packages.homeassistant-stubs.dist
- tests.home-assistant-components.cloud
- tests.home-assistant-components.default_config

  :white_check_mark: 25 packages built:

- python313Packages.matter-python-client
- python313Packages.matter-python-client.dist
- python314Packages.matter-python-client
- python314Packages.matter-python-client.dist
- tests.home-assistant-components.alexa
- tests.home-assistant-components.automation
- tests.home-assistant-components.cast
- tests.home-assistant-components.google_assistant
- tests.home-assistant-components.http
- tests.home-assistant-components.loqed
- tests.home-assistant-components.matter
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

home-assistant
<pre>
tests/auth/test_init.py::test_remove_refresh_token
tests/auth/test_init.py::test_one_long_lived_access_token_per_refresh_token
tests/auth/test_init.py::test_access_token_with_empty_key
  /nix/store/nix1g5xydh7gqybyxcf30fxfg0rjka6w-python3.14-pyjwt-2.12.1/lib/python3.14/site-packages/jwt/api_jwt.py:365: InsecureKeyLengthWarning: The HMAC key is 0 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    decoded = self.decode_complete(

tests/auth/test_init.py::test_reject_token_with_invalid_json_payload
  /build/source/tests/auth/test_init.py:1341: InsecureKeyLengthWarning: The HMAC key is 7 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    token_with_invalid_json = jws.encode(

tests/auth/test_init.py::test_reject_token_with_not_dict_json_payload
  /build/source/tests/auth/test_init.py:1351: InsecureKeyLengthWarning: The HMAC key is 7 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    token_not_a_dict_json = jws.encode(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_bootstrap.py::test_setting_up_empty_config[False] - assert False
FAILED tests/test_bootstrap.py::test_setting_up_config[False] - assert False
====== 2 failed, 7251 passed, 2 skipped, 23 warnings in 70.03s (0:01:10) =======</pre>

tests.home-assistant-components.cloud
<pre>
tests/components/cloud/test_alexa_config.py: 2 warnings
tests/components/cloud/test_client.py: 5 warnings
tests/components/cloud/test_entity.py: 1 warning
tests/components/cloud/test_google_config.py: 8 warnings
tests/components/cloud/test_http_api.py: 81 warnings
tests/components/cloud/test_init.py: 3 warnings
tests/components/cloud/test_onboarding.py: 1 warning
tests/components/cloud/test_stt.py: 1 warning
tests/components/cloud/test_system_health.py: 1 warning
tests/components/cloud/test_tts.py: 9 warnings
  /nix/store/nix1g5xydh7gqybyxcf30fxfg0rjka6w-python3.14-pyjwt-2.12.1/lib/python3.14/site-packages/jwt/api_jwt.py:147: InsecureKeyLengthWarning: The HMAC key is 4 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    return self._jws.encode(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 2 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/cloud/test_http_api.py::test_download_support_package - AssertionError: assert [+ received] == [- snapshot]
================= 1 failed, 421 passed, 114 warnings in 46.15s =================</pre>

tests.home-assistant-components.default_config
<pre>  File &quot;/nix/store/pima2in6b7pax7n0i7d54n1l3x4cqx8a-python3.14-aiodns-4.0.0/lib/python3.14/site-packages/aiodns/__init__.py&quot;, line 381, in getaddrinfo
    fut, cb = self._get_future_callback()
  File &quot;/nix/store/pima2in6b7pax7n0i7d54n1l3x4cqx8a-python3.14-aiodns-4.0.0/lib/python3.14/site-packages/aiodns/__init__.py&quot;, line 175, in _get_future_callback
    future: asyncio.Future[_T] = self.loop.create_future()
  File &quot;/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/base_events.py&quot;, line 459, in create_future
    return futures.Future(loop=self)
aiodns.error.DNSError: (11, &#x27;Could not contact DNS servers&#x27;)
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/default_config/test_init.py::test_setup - assert False
======================== 1 failed, 2 warnings in 2.58s =========================</pre>
