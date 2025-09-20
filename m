From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyipv8: 3.0.2197-unstable-2025-07-29 -> 3.1; tribler: 8.2.3 -> 8.2.3-unstable-2025-10-14
Date: Sat, 20 Sep 2025 22:38:10 +0000
Message-ID: <444792.c3315302577@nixpkgs.nixlore.dev>
In-Reply-To: <444792@nixpkgs.nixlore.dev>
References: <444792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444792#issuecomment-3315302577
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444792`
Commit: [`8aa60c6a7b82cfab3e0f123aa6ee691ead33be7f`](https://github.com/NixOS/nixpkgs/commit/8aa60c6a7b82cfab3e0f123aa6ee691ead33be7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8aa60c6a7b82cfab3e0f123aa6ee691ead33be7f..pull/444792/head))
Merge: [`b074750e5d3487b0d824523701f4033f17581ccd`](https://github.com/NixOS/nixpkgs/commit/b074750e5d3487b0d824523701f4033f17581ccd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17885621210

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tribler
- tribler.dist

  :white_check_mark: 4 packages built:

- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist

---

Error logs: `x86_64-linux`

tribler
<pre>collecting 706 items / 1 error
collected 748 items / 1 error / 8 deselected / 740 selected

==================================== ERRORS ====================================
_ ERROR collecting src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py _
ImportError while importing test module &#x27;/build/source/src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py:12: in &lt;module&gt;
    from tribler.core.rendezvous.rendezvous_hook import RendezvousHook
src/tribler/core/rendezvous/rendezvous_hook.py:6: in &lt;module&gt;
    from ipv8.types import Peer
E   ModuleNotFoundError: No module named &#x27;ipv8.types&#x27;
=========================== short test summary info ============================
ERROR src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 8 deselected, 1 error in 1.29s ========================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tribler
- tribler.dist

  :white_check_mark: 4 packages built:

- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist

---

Error logs: `aarch64-linux`

tribler
<pre>collecting 127 items
collected 748 items / 1 error / 8 deselected / 740 selected

==================================== ERRORS ====================================
_ ERROR collecting src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py _
ImportError while importing test module &#x27;/build/source/src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py:12: in &lt;module&gt;
    from tribler.core.rendezvous.rendezvous_hook import RendezvousHook
src/tribler/core/rendezvous/rendezvous_hook.py:6: in &lt;module&gt;
    from ipv8.types import Peer
E   ModuleNotFoundError: No module named &#x27;ipv8.types&#x27;
=========================== short test summary info ============================
ERROR src/tribler/test_unit/core/rendezvous/test_rendezvous_hook.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 8 deselected, 1 error in 0.95s ========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.pyipv8
- python312Packages.pyipv8.dist
- python313Packages.pyipv8
- python313Packages.pyipv8.dist
