From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.samsungtvws: 2.7.2 -> 3.0.3
Date: Mon, 19 Jan 2026 23:23:42 +0000
Message-ID: <481771.c3770424816@nixpkgs.nixlore.dev>
In-Reply-To: <481771@nixpkgs.nixlore.dev>
References: <481771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481771#issuecomment-3770424816
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481771`
Commit: [`2e2b96f3e72d3433c261e2f2e040a8caeec4a199`](https://github.com/NixOS/nixpkgs/commit/2e2b96f3e72d3433c261e2f2e040a8caeec4a199) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e2b96f3e72d3433c261e2f2e040a8caeec4a199..pull/481771/head))
Merge: [`ea249089906f85b1fe83d85900931a6b32185fb8`](https://github.com/NixOS/nixpkgs/commit/ea249089906f85b1fe83d85900931a6b32185fb8)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/21153809137

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481771-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6amr3c4mkhjw3rabfy9a3nw2jaz1kx8a-python3.13-samsungtvws-3.0.3 \
  /nix/store/nwyj20a9l559xkfyi0q6449d7a6skgxf-python3.13-samsungtvws-3.0.3-dist \
  /nix/store/qqqy278mmgc0azmffb0gbsjfkiv8dngh-homeassistant-test-samsungtv-2026.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481771-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zw58iaf19rik5gcwhxjigm364zp2xw0k-python3.13-samsungtvws-3.0.3 \
  /nix/store/c6q42s0q2cdrlbpf3rcmmgidd94dfmbr-python3.13-samsungtvws-3.0.3-dist \
  /nix/store/ln8nd73365jvmlch7s71qlyihqv3ld55-homeassistant-test-samsungtv-2026.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481771-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g19b76gq1crk4a7rw2i7l4dk7921qyz6-python3.13-samsungtvws-3.0.3 \
  /nix/store/22zn94653ifc3xm09qyab8yx2jkhyfj9-python3.13-samsungtvws-3.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481771-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/x93dw8pdhh7a11wjzdbfl4p9fhjfnz70-python3.13-samsungtvws-3.0.3 \
  /nix/store/67alkxy85gbqddhf8wi4qrlk60kxf3gg-python3.13-samsungtvws-3.0.3-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.samsungtvws
- python314Packages.samsungtvws.dist

  :white_check_mark: 3 packages built:

- python313Packages.samsungtvws
- python313Packages.samsungtvws.dist
- tests.home-assistant-component-tests.samsungtv

---

Error logs: `x86_64-linux`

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
/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_async_remote.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.47s ===============================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.samsungtvws
- python314Packages.samsungtvws.dist

  :white_check_mark: 3 packages built:

- python313Packages.samsungtvws
- python313Packages.samsungtvws.dist
- tests.home-assistant-component-tests.samsungtv

---

Error logs: `aarch64-linux`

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
/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_async_remote.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.25s ===============================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.samsungtvws
- python314Packages.samsungtvws.dist

  :white_check_mark: 2 packages built:

- python313Packages.samsungtvws
- python313Packages.samsungtvws.dist

---

Error logs: `x86_64-darwin`

python314Packages.samsungtvws
<pre>asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 8 items / 1 error
collected 20 items / 1 error

==================================== ERRORS ====================================
_________________ ERROR collecting tests/test_async_remote.py __________________
tests/test_async_remote.py:28: in &lt;module&gt;
    ED_APPS_LAUNCH_FUTURE = create_future_with_result(ED_APPS_LAUNCH_SAMPLE)
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_async_remote.py:23: in create_future_with_result
    future = asyncio.Future()
             ^^^^^^^^^^^^^^^^
/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_async_remote.py - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.56s ===============================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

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
=============================== 1 error in 0.26s ===============================</pre>
