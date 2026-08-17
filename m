From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodbus: 3.14.0 -> 3.15.0
Date: Mon, 17 Aug 2026 10:33:01 +0000
Message-ID: <553605.c5314911760@nixpkgs.nixlore.dev>
In-Reply-To: <553605@nixpkgs.nixlore.dev>
References: <553605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553605#issuecomment-5314911760
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553605`
Commit: `98f3332ca9a89239a33150454c7aa8a998d1be3b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.stiebel_eltron

  :white_check_mark: 25 packages built:

- expliot
- home-assistant-custom-components.solax_modbus
- home-assistant-custom-components.systemair
- pdudaemon
- python313Packages.modbus-connection
- python313Packages.pyiskra
- python313Packages.pymodbus
- python313Packages.pysaunum
- python313Packages.pysmarty2
- python313Packages.pystiebeleltron
- python313Packages.python-dali
- python313Packages.python-qube-heatpump
- python314Packages.modbus-connection
- python314Packages.pyiskra
- python314Packages.pymodbus
- python314Packages.pysaunum
- python314Packages.pysmarty2
- python314Packages.pystiebeleltron
- python314Packages.python-dali
- python314Packages.python-qube-heatpump
- tests.home-assistant-components.hr_energy_qube
- tests.home-assistant-components.iskra
- tests.home-assistant-components.modbus
- tests.home-assistant-components.saunum
- tests.home-assistant-components.smarty

---

tests.home-assistant-components.stiebel_eltron
<pre>ERROR tests/components/stiebel_eltron/test_config_flow.py::test_reconfigure_flow_errors[cannot_connect] - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_reconfigure_flow_errors[unknown] - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_reconfigure_flow_already_configured - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_already_configured - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_dhcp_discovery_flow - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_dhcp_discovery_updates_host - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_dhcp_discovery_already_configured - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_dhcp_discovery_errors[cannot_connect] - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_config_flow.py::test_dhcp_discovery_errors[unknown] - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_diagnostics.py::test_diagnostics - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_async_setup_entry_success - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_async_setup_entry_with_custom_port - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_async_setup_entry_without_port - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_async_setup_entry_cannot_connect - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_async_setup_entry_modbus_error - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_async_setup_entry_coordinator_update_fails - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_connection_lost_reloads_entry - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_unload_entry_closes_connection - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
ERROR tests/components/stiebel_eltron/test_init.py::test_unload_entry_does_not_close_connection_if_platform_unload_fails - AttributeError: &#x27;MockModbusConnection&#x27; object has no attribute &#x27;connect&#x27;. Did you mean: &#x27;connected&#x27;?
======================== 2 warnings, 39 errors in 1.94s ========================</pre>
