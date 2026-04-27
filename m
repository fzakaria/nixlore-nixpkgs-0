From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tailscale: 0.6.2 -> 0.8.0
Date: Mon, 27 Apr 2026 13:49:53 +0000
Message-ID: <514005.c4327505661@nixpkgs.nixlore.dev>
In-Reply-To: <514005@nixpkgs.nixlore.dev>
References: <514005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514005#issuecomment-4327505661
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514005`
Commit: `2f757fc6c00dcfe5054173100f96398f24d97fa3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.tailscale

  :white_check_mark: 4 packages built:

- python313Packages.tailscale
- python313Packages.tailscale.dist
- python314Packages.tailscale
- python314Packages.tailscale.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.tailscale
<pre>  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/tailscale/test_binary_sensor.py::test_tailscale_binary_sensors - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_config_flow.py::test_full_user_flow - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_config_flow.py::test_full_flow_with_authentication_error - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_config_flow.py::test_connection_error - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_config_flow.py::test_reauth_flow - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_config_flow.py::test_reauth_with_authentication_error - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_config_flow.py::test_reauth_api_error - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_coordinator.py::test_remove_stale_devices - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_coordinator.py::test_no_devices_removed_when_all_present - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_diagnostics.py::test_diagnostics - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_init.py::test_load_unload_config_entry - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_init.py::test_config_entry_not_ready - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_init.py::test_config_entry_authentication_failed - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
ERROR tests/components/tailscale/test_sensor.py::test_tailscale_sensors - mashumaro.exceptions.InvalidFieldValue: Field &quot;devices&quot; of type dict[str, D...
======================== 2 warnings, 14 errors in 0.74s ========================</pre>
