From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaxencoapi: 1.0.7 -> 2.0.1
Date: Fri, 15 May 2026 18:28:44 +0000
Message-ID: <517775.c4462275447@nixpkgs.nixlore.dev>
In-Reply-To: <517775@nixpkgs.nixlore.dev>
References: <517775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517775#issuecomment-4462275447
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517775`
Commit: [`6f8842d1dfaed166aaa53411498b30b393acbf15`](https://github.com/NixOS/nixpkgs/commit/6f8842d1dfaed166aaa53411498b30b393acbf15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f8842d1dfaed166aaa53411498b30b393acbf15..pull/517775/head))
Merge: [`31000f52c6447b21f9199370bf07bebe5618423e`](https://github.com/NixOS/nixpkgs/commit/31000f52c6447b21f9199370bf07bebe5618423e)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/25934417136

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.myneomitis

  :white_check_mark: 4 packages built:

- python313Packages.pyaxencoapi
- python313Packages.pyaxencoapi.dist
- python314Packages.pyaxencoapi
- python314Packages.pyaxencoapi.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.myneomitis
<pre>FAILED tests/components/myneomitis/test_climate.py::test_ntd_changeover_sets_cool - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_handle_ws_update_empty_returns - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_override_temp_update_from_websocket - TypeError: &#x27;NoneType&#x27; object is not subscriptable
FAILED tests/components/myneomitis/test_climate.py::test_target_temp_update_from_websocket_sub_device - TypeError: &#x27;NoneType&#x27; object is not subscriptable
FAILED tests/components/myneomitis/test_climate.py::test_targetmode_standby_sets_off - TypeError: &#x27;NoneType&#x27; object is not subscriptable
FAILED tests/components/myneomitis/test_climate.py::test_changeover_updates_hvac_when_not_off - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_set_preset_mode_standby_sets_off - homeassistant.exceptions.ServiceNotFound: Action climate.set_preset_mode no...
FAILED tests/components/myneomitis/test_climate.py::test_set_preset_mode_when_hvac_off_ntd_sets_cool - homeassistant.exceptions.ServiceNotFound: Action climate.set_hvac_mode not ...
FAILED tests/components/myneomitis/test_climate.py::test_set_hvac_mode_restore_fallback_uses_first_non_standby - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_set_hvac_mode_off_api_error - assert None is not None
FAILED tests/components/myneomitis/test_init.py::test_minimal_setup - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_unload_entry_success - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_unload_entry_logs_on_disconnect_error - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_homeassistant_stop_disconnects_websocket - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_homeassistant_stop_logs_on_disconnect_error - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_select.py::test_entities - assert []
FAILED tests/components/myneomitis/test_select.py::test_select_option - homeassistant.exceptions.ServiceNotFound: Action select.select_option not f...
FAILED tests/components/myneomitis/test_select.py::test_websocket_state_update - assert None is not None
FAILED tests/components/myneomitis/test_select.py::test_device_becomes_unavailable - assert None is not None
================== 31 failed, 12 passed, 2 warnings in 4.51s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.myneomitis

  :white_check_mark: 4 packages built:

- python313Packages.pyaxencoapi
- python313Packages.pyaxencoapi.dist
- python314Packages.pyaxencoapi
- python314Packages.pyaxencoapi.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-components.myneomitis
<pre>FAILED tests/components/myneomitis/test_climate.py::test_ntd_changeover_sets_cool - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_handle_ws_update_empty_returns - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_override_temp_update_from_websocket - TypeError: &#x27;NoneType&#x27; object is not subscriptable
FAILED tests/components/myneomitis/test_climate.py::test_target_temp_update_from_websocket_sub_device - TypeError: &#x27;NoneType&#x27; object is not subscriptable
FAILED tests/components/myneomitis/test_climate.py::test_targetmode_standby_sets_off - TypeError: &#x27;NoneType&#x27; object is not subscriptable
FAILED tests/components/myneomitis/test_climate.py::test_changeover_updates_hvac_when_not_off - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_set_preset_mode_standby_sets_off - homeassistant.exceptions.ServiceNotFound: Action climate.set_preset_mode no...
FAILED tests/components/myneomitis/test_climate.py::test_set_preset_mode_when_hvac_off_ntd_sets_cool - homeassistant.exceptions.ServiceNotFound: Action climate.set_hvac_mode not ...
FAILED tests/components/myneomitis/test_climate.py::test_set_hvac_mode_restore_fallback_uses_first_non_standby - assert None is not None
FAILED tests/components/myneomitis/test_climate.py::test_set_hvac_mode_off_api_error - assert None is not None
FAILED tests/components/myneomitis/test_init.py::test_minimal_setup - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_unload_entry_success - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_unload_entry_logs_on_disconnect_error - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_homeassistant_stop_disconnects_websocket - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_init.py::test_homeassistant_stop_logs_on_disconnect_error - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/myneomitis/test_select.py::test_entities - assert []
FAILED tests/components/myneomitis/test_select.py::test_select_option - homeassistant.exceptions.ServiceNotFound: Action select.select_option not f...
FAILED tests/components/myneomitis/test_select.py::test_websocket_state_update - assert None is not None
FAILED tests/components/myneomitis/test_select.py::test_device_becomes_unavailable - assert None is not None
================== 31 failed, 12 passed, 2 warnings in 3.77s ===================</pre>
