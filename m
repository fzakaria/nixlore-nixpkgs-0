From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioesphomeapi: 41.13.0 -> 42.0.0
Date: Fri, 17 Oct 2025 03:04:24 +0000
Message-ID: <452747.c3413614678@nixpkgs.nixlore.dev>
In-Reply-To: <452747@nixpkgs.nixlore.dev>
References: <452747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452747#issuecomment-3413614678
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452747`
Commit: `a3848316a908d5a22d8f9fcfe2f17b4151186131`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.aioesphomeapi
- python312Packages.aioesphomeapi.dist

  :white_check_mark: 5 packages built:

- esphome
- esphome.dist
- python313Packages.aioesphomeapi
- python313Packages.aioesphomeapi.dist
- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

python312Packages.aioesphomeapi
<pre>/nix/store/d5bvj78dzx6wjnz13vawcjb3pa5hpdkv-python3-3.12.11/lib/python3.12/unittest/mock.py:960: AssertionError
------------------------------ Captured log call -------------------------------
DEBUG    aioesphomeapi.zeroconf:zeroconf.py:47 Creating new AsyncZeroconf instance
ERROR    zeroconf:net.py:301 Address in use when binding to (&#x27;127.0.0.1&#x27;, 5353); On BSD based systems sharing the same port with another stack may require processes to run with the same UID; When using avahi, make sure disallow-other-stacks is set to no in avahi-daemon.conf
DEBUG    aioesphomeapi.host_resolver:host_resolver.py:338 Adding DNS resolution task for example.local
DEBUG    aioesphomeapi.host_resolver:host_resolver.py:346 Also adding DNS resolution without .local suffix for example
=========================== short test summary info ============================
FAILED tests/test_host_resolver.py::test_resolve_host_mdns_and_dns - aioesphomeapi.core.ResolveAPIError: Cannot start mDNS sockets while resolvi...
FAILED tests/test_host_resolver.py::test_resolve_host_mdns_and_dns_slow_mdns_wins - aioesphomeapi.core.ResolveAPIError: Cannot start mDNS sockets while resolvi...
FAILED tests/test_host_resolver.py::test_resolve_host_mdns_and_dns_exception_mdns_wins - aioesphomeapi.core.ResolveAPIError: Cannot start mDNS sockets while resolvi...
FAILED tests/test_host_resolver.py::test_resolve_host_mdns_and_dns_fast_mdns_wins - aioesphomeapi.core.ResolveAPIError: Cannot start mDNS sockets while resolvi...
FAILED tests/test_host_resolver.py::test_resolve_host_mdns_cache - aioesphomeapi.core.ResolveAPIError: Cannot start mDNS sockets while resolvi...
FAILED tests/test_host_resolver.py::test_resolve_host_mdns_empty - AssertionError: Expected &#x27;_async_resolve_short_host_zeroconf&#x27; to be called ...
ERROR tests/test_host_resolver.py::test_resolve_host_zeroconf - OSError: [Errno 48] Address already in use
ERROR tests/test_host_resolver.py::test_resolve_host_passed_zeroconf - OSError: [Errno 48] Address already in use
ERROR tests/test_host_resolver.py::test_resolve_host_zeroconf_empty - OSError: [Errno 48] Address already in use
ERROR tests/test_host_resolver.py::test_resolve_host_zeroconf_fails - OSError: [Errno 48] Address already in use
ERROR tests/test_host_resolver.py::test_resolve_host_zeroconf_service_info_oserror - OSError: [Errno 48] Address already in use
ERROR tests/test_host_resolver.py::test_resolve_host_create_zeroconf_oserror - OSError: [Errno 48] Address already in use
============== 6 failed, 641 passed, 1 skipped, 6 errors in 2.54s ==============</pre>
