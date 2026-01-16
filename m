From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pynina: 0.3.6 -> 1.0.2
Date: Fri, 16 Jan 2026 20:11:44 +0000
Message-ID: <480797.c3761630776@nixpkgs.nixlore.dev>
In-Reply-To: <480797@nixpkgs.nixlore.dev>
References: <480797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480797#issuecomment-3761630776
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480797`
Commit: `e96dce28656151b49f25f86dd8b6413c64c08020`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.nina

  :white_check_mark: 4 packages built:

- python313Packages.pynina
- python313Packages.pynina.dist
- python314Packages.pynina
- python314Packages.pynina.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.nina
<pre>FAILED tests/components/nina/test_binary_sensor.py::test_sensors - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_binary_sensor.py::test_sensors_without_corona_filter - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_binary_sensor.py::test_sensors_with_area_filter - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_step_user_connection_error - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_step_user_unexpected_exception - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_step_user - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_step_user_no_selection - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_step_user_already_configured - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_options_flow_init - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_options_flow_with_no_selection - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_options_flow_connection_error - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_options_flow_unexpected_exception - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_config_flow.py::test_options_flow_entity_removal - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_diagnostics.py::test_diagnostics - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_init.py::test_config_migration_from1_1 - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_init.py::test_config_migration_from1_2 - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_init.py::test_config_migration_downgrade - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_init.py::test_config_entry_not_ready - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
FAILED tests/components/nina/test_init.py::test_sensors_connection_error - AttributeError: module &#x27;pynina&#x27; has no attribute &#x27;baseApi&#x27;
============================== 19 failed in 1.83s ==============================</pre>
