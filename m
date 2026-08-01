From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xiaomi-ble: 1.15.0 -> 1.16.0
Date: Sat, 01 Aug 2026 21:17:11 +0000
Message-ID: <548218.c5153478061@nixpkgs.nixlore.dev>
In-Reply-To: <548218@nixpkgs.nixlore.dev>
References: <548218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548218#issuecomment-5153478061
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548218`
Commit: `01814deffb924e827f1c3e5650265f5b5e2ce021`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.xiaomi_ble

  :white_check_mark: 2 packages built:

- python313Packages.xiaomi-ble
- python314Packages.xiaomi-ble

---

tests.home-assistant-components.xiaomi_ble
<pre>
tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

tests/components/xiaomi_ble/test_binary_sensor.py: 10 warnings
tests/components/xiaomi_ble/test_config_flow.py: 39 warnings
tests/components/xiaomi_ble/test_device_trigger.py: 17 warnings
tests/components/xiaomi_ble/test_event.py: 10 warnings
tests/components/xiaomi_ble/test_sensor.py: 16 warnings
  /nix/store/yr98i0s2khr9vabmpgmgdnm9p76wbww9-python3.14-pytest-socket-0.8.0/lib/python3.14/site-packages/pytest_socket/__init__.py:356: UserWarning: A test tried to use socket.socket.connect() with host &quot;None&quot; (allowed: &quot;127.0.0.1&quot;).
    raise SocketConnectBlockedError(allowed_list, host)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/xiaomi_ble/test_binary_sensor.py::test_unavailable - AssertionError: assert &#x27;on&#x27; == &#x27;unavailable&#x27;

  - unavailable
  + on
================== 1 failed, 91 passed, 94 warnings in 5.73s ===================</pre>
