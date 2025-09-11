From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.accuweather: 4.2.0 -> 4.2.1
Date: Thu, 11 Sep 2025 23:51:50 +0000
Message-ID: <442147.c3283001935@nixpkgs.nixlore.dev>
In-Reply-To: <442147@nixpkgs.nixlore.dev>
References: <442147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442147#issuecomment-3283001935
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442147`
Commit: `cff69952f53010feeebf833e69c2c488beee412e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.accuweather

  :white_check_mark: 4 packages built:

- python312Packages.accuweather
- python312Packages.accuweather.dist
- python313Packages.accuweather
- python313Packages.accuweather.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.accuweather
<pre>  File &quot;/nix/store/xb9nv647wd30hxyjl1g2szw3yb7q0xzs-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/connector.py&quot;, line 1532, in _create_direct_connection
    hosts = await self._resolve_host(host, port, traces=traces)
  File &quot;/nix/store/xb9nv647wd30hxyjl1g2szw3yb7q0xzs-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/connector.py&quot;, line 1139, in _resolve_host
    resolved_host_task = asyncio.Task(coro, loop=loop, eager_start=True)
  File &quot;/nix/store/xb9nv647wd30hxyjl1g2szw3yb7q0xzs-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/connector.py&quot;, line 1179, in _resolve_host_with_throttle
    addrs = await self._resolver.resolve(host, port, family=self._family)
  File &quot;/nix/store/xb9nv647wd30hxyjl1g2szw3yb7q0xzs-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages/aiohttp/resolver.py&quot;, line 117, in resolve
    resp = await self._resolver.getaddrinfo(
  File &quot;/nix/store/h1pv76j5f3g0cz4gaxd1rs39018ksryx-python3.13-aiodns-3.5.0/lib/python3.13/site-packages/aiodns/__init__.py&quot;, line 244, in getaddrinfo
    fut, cb = self._get_future_callback()
  File &quot;/nix/store/h1pv76j5f3g0cz4gaxd1rs39018ksryx-python3.13-aiodns-3.5.0/lib/python3.13/site-packages/aiodns/__init__.py&quot;, line 152, in _get_future_callback
    future: asyncio.Future[_T] = self.loop.create_future()
  File &quot;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/asyncio/base_events.py&quot;, line 459, in create_future
    return futures.Future(loop=self)
aiodns.error.DNSError: (11, &#x27;Could not contact DNS servers&#x27;)
--------------------------- snapshot report summary ----------------------------
268 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/accuweather/test_config_flow.py::test_api_key_too_short - RuntimeError: Task &lt;Task pending name=&#x27;Task-13&#x27; coro=&lt;TCPConnector._resolve...
========================= 1 failed, 30 passed in 5.09s =========================</pre>
