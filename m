From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.nextdns: 4.0.0 -> 4.1.0
Date: Fri, 15 Aug 2025 19:31:31 +0000
Message-ID: <434045.c3192525901@nixpkgs.nixlore.dev>
In-Reply-To: <434045@nixpkgs.nixlore.dev>
References: <434045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434045#issuecomment-3192525901
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434045`
Commit: `80ff0bbce1028ab7b2771408d46e615f0e1a6fbb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.nextdns

  :white_check_mark: 4 packages built:

- python312Packages.nextdns
- python312Packages.nextdns.dist
- python313Packages.nextdns
- python313Packages.nextdns.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.nextdns
<pre>        __file__   = '/build/source/tests/components/nextdns/__init__.py'
        __loader__ = <_frozen_importlib_external.SourceFileLoader object at 0x7fffef255d90>
        __name__   = 'tests.components.nextdns'
        __package__ = 'tests.components.nextdns'
        __path__   = ['/build/source/tests/components/nextdns']
        __spec__   = ModuleSpec(name='tests.components.nextdns', loader=<_frozen_importlib_external.SourceFileLoader object at 0x7fffef255d...ld/source/tests/components/nextdns/__init__.py', submodule_search_locations=['/build/source/tests/components/nextdns'])
        contextmanager = <function contextmanager at 0x7ffff72e0b80>
        patch      = <function patch at 0x7ffff55ab4c0>
=========================== short test summary info ============================
ERROR tests/components/nextdns/test_binary_sensor.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_button.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_config_flow.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_coordinator.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_diagnostics.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_init.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_sensor.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_switch.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
ERROR tests/components/nextdns/test_system_health.py - TypeError: Settings.__init__() missing 1 required positional argument: 'bav'
!!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 9 errors in 0.63s ===============================</pre>
