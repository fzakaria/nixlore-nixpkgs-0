From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.goodwe: 0.4.8 -> 0.4.9
Date: Tue, 10 Feb 2026 02:54:33 +0000
Message-ID: <488379.c3875032673@nixpkgs.nixlore.dev>
In-Reply-To: <488379@nixpkgs.nixlore.dev>
References: <488379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488379#issuecomment-3875032673
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488379`
Commit: [`3eb3dac662c1bef9df33a5c5387a078021f00f0e`](https://github.com/NixOS/nixpkgs/commit/3eb3dac662c1bef9df33a5c5387a078021f00f0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3eb3dac662c1bef9df33a5c5387a078021f00f0e..pull/488379/head))
Merge: [`81def543fc4051637c670caabf24e0f9ef526f93`](https://github.com/NixOS/nixpkgs/commit/81def543fc4051637c670caabf24e0f9ef526f93)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21817462322

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.goodwe
- python314Packages.goodwe.dist

  :white_check_mark: 3 packages built:

- python313Packages.goodwe
- python313Packages.goodwe.dist
- tests.home-assistant-component-tests.goodwe

---

Error logs: `x86_64-linux`

python314Packages.goodwe
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:381: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:439: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_et.py::GW10K_ET_fw819_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_et.py::GW10K_ET_fw1023_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 0.52s ===============================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.goodwe
- python314Packages.goodwe.dist

  :white_check_mark: 3 packages built:

- python313Packages.goodwe
- python313Packages.goodwe.dist
- tests.home-assistant-component-tests.goodwe

---

Error logs: `aarch64-linux`

python314Packages.goodwe
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:381: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:439: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_et.py::GW10K_ET_fw819_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_et.py::GW10K_ET_fw1023_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 0.32s ===============================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.goodwe
- python314Packages.goodwe.dist

  :white_check_mark: 2 packages built:

- python313Packages.goodwe
- python313Packages.goodwe.dist

---

Error logs: `x86_64-darwin`

python314Packages.goodwe
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:381: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:439: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_et.py::GW10K_ET_fw819_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_et.py::GW10K_ET_fw1023_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 0.97s ===============================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.goodwe
- python314Packages.goodwe.dist

  :white_check_mark: 2 packages built:

- python313Packages.goodwe
- python313Packages.goodwe.dist

---

Error logs: `aarch64-darwin`

python314Packages.goodwe
<pre>==================================== ERRORS ====================================
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:381: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
______________________ ERROR collecting tests/test_et.py _______________________
tests/test_et.py:439: in __init__
    asyncio.get_event_loop().run_until_complete(self.read_device_info())
    ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/asyncio/events.py:715: in get_event_loop
    raise RuntimeError(&#x27;There is no current event loop in thread %r.&#x27;
E   RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
=========================== short test summary info ============================
ERROR tests/test_et.py::GW10K_ET_fw819_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
ERROR tests/test_et.py::GW10K_ET_fw1023_Test - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 2 errors in 0.40s ===============================</pre>
