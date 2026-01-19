From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.samsungtvws: 2.7.2 -> 3.0.3
Date: Mon, 19 Jan 2026 23:25:38 +0000
Message-ID: <481771.c3770427790@nixpkgs.nixlore.dev>
In-Reply-To: <481771@nixpkgs.nixlore.dev>
References: <481771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481771#issuecomment-3770427790
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481771`
Commit: `2e2b96f3e72d3433c261e2f2e040a8caeec4a199`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python314Packages.samsungtvws
- python314Packages.samsungtvws.dist

  :white_check_mark: 2 packages built:

- python313Packages.samsungtvws
- python313Packages.samsungtvws.dist

---

Error logs: `aarch64-darwin`

python314Packages.samsungtvws
<pre>plugins: asyncio-1.3.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collected 20 items / 1 error

==================================== ERRORS ====================================
_________________ ERROR collecting tests/test_async_remote.py __________________
tests/test_async_remote.py:28: in &lt;module&gt;
    ED_APPS_LAUNCH_FUTURE = create_future_with_result(ED_APPS_LAUNCH_SAMPLE)
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_async_remote.py:23: in create_future_with_result
    future = asyncio.Future()
             ^^^^^^^^^^^^^^^^
/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_async_remote.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.31s ===============================</pre>
