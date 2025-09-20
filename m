From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pypck: 0.8.10 -> 0.9.2
Date: Sat, 20 Sep 2025 07:39:44 +0000
Message-ID: <444552.c3314741064@nixpkgs.nixlore.dev>
In-Reply-To: <444552@nixpkgs.nixlore.dev>
References: <444552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444552#issuecomment-3314741064
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444552`
Commit: `81d447d4f14516d98622ee562e08a83483bd4514`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.lcn

  :white_check_mark: 4 packages built:

- python312Packages.pypck
- python312Packages.pypck.dist
- python313Packages.pypck
- python313Packages.pypck.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.lcn
<pre>FAILED tests/components/lcn/test_switch.py::test_output_turn_off - AttributeError: 'NoneType' object has no attribute 'state' and no __dict__ ...
FAILED tests/components/lcn/test_switch.py::test_relay_turn_on - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/lcn/test_switch.py::test_relay_turn_off - AttributeError: 'NoneType' object has no attribute 'state' and no __dict__ ...
FAILED tests/components/lcn/test_switch.py::test_regulatorlock_turn_on - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/lcn/test_switch.py::test_regulatorlock_turn_off - AttributeError: 'NoneType' object has no attribute 'state' and no __dict__ ...
FAILED tests/components/lcn/test_switch.py::test_keylock_turn_on - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/lcn/test_switch.py::test_keylock_turn_off - AttributeError: 'NoneType' object has no attribute 'state' and no __dict__ ...
FAILED tests/components/lcn/test_switch.py::test_pushed_output_status_change - TypeError: PchkConnectionManager.get_address_conn() takes 2 positional argu...
FAILED tests/components/lcn/test_switch.py::test_pushed_relay_status_change - TypeError: PchkConnectionManager.get_address_conn() takes 2 positional argu...
FAILED tests/components/lcn/test_switch.py::test_pushed_regulatorlock_status_change - TypeError: PchkConnectionManager.get_address_conn() takes 2 positional argu...
FAILED tests/components/lcn/test_switch.py::test_pushed_keylock_status_change - TypeError: PchkConnectionManager.get_address_conn() takes 2 positional argu...
FAILED tests/components/lcn/test_switch.py::test_unload_config_entry - AttributeError: 'NoneType' object has no attribute 'state'
FAILED tests/components/lcn/test_websocket.py::test_lcn_entities_command[payload0] - AssertionError: assert 0 == 22
FAILED tests/components/lcn/test_websocket.py::test_lcn_entities_command[payload1] - AssertionError: assert 0 == 21
FAILED tests/components/lcn/test_websocket.py::test_lcn_devices_scan_command - TypeError: PchkConnectionManager.get_address_conn() takes 2 positional argu...
FAILED tests/components/lcn/test_websocket.py::test_lcn_devices_add_command - AssertionError: {'error': {'code': 'unknown_error', 'message': 'Unknown err...
FAILED tests/components/lcn/test_websocket.py::test_lcn_devices_delete_command - AssertionError: assert {'address': (0, 7, False), 'hardware_serial': -1, 'h...
FAILED tests/components/lcn/test_websocket.py::test_lcn_entities_add_command - AssertionError: {'error': {'code': 'unknown_error', 'message': 'Unknown err...
FAILED tests/components/lcn/test_websocket.py::test_lcn_entities_add_existing_error - AssertionError: {'error': {'code': 'unknown_error', 'message': 'Unknown err...
======================== 103 failed, 33 passed in 3.68s ========================</pre>
