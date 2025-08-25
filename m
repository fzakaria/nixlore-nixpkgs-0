From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Mon, 25 Aug 2025 22:11:46 +0000
Message-ID: <430510.r3153190270@nixpkgs.nixlore.dev>
In-Reply-To: <430510@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#pullrequestreview-3153190270
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Anomaly & Gamma both working. I'm getting crashes in Gamma, but that's not an issue due to this package.

## `nixpkgs-review` result for [#430510](https://github.com/NixOS/nixpkgs/pull/430510)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430510`
Commit: [`04b2785a3f0063639255383c8a08ecc7c3786d15`](https://github.com/NixOS/nixpkgs/commit/04b2785a3f0063639255383c8a08ecc7c3786d15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04b2785a3f0063639255383c8a08ecc7c3786d15..pull/430510/head))
Merge: [`74478627af467aaf9d0cbadbebddac58f7e6abf0`](https://github.com/NixOS/nixpkgs/commit/74478627af467aaf9d0cbadbebddac58f7e6abf0)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/17220704928

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gamma-launcher
- gamma-launcher.dist
- python312Packages.python-unrar
- python312Packages.python-unrar.dist
- python313Packages.python-unrar
- python313Packages.python-unrar.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gamma-launcher
- gamma-launcher.dist
- python312Packages.python-unrar
- python312Packages.python-unrar.dist
- python313Packages.python-unrar
- python313Packages.python-unrar.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- gamma-launcher
- gamma-launcher.dist
- python312Packages.python-unrar
- python312Packages.python-unrar.dist
- python313Packages.python-unrar
- python313Packages.python-unrar.dist

---

Error logs: `x86_64-darwin`

python312Packages.python-unrar
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting unrar/tests/test_rarfile.py _________________
unrar/tests/test_rarfile.py:22: in &lt;module&gt;
    from unrar.rarfile import (
unrar/rarfile.py:26: in &lt;module&gt;
    from unrar import unrarlib
unrar/unrarlib.py:54: in &lt;module&gt;
    unrarlib = ctypes.cdll.LoadLibrary(lib_path)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11/lib/python3.12/ctypes/__init__.py:460: in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
/nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11/lib/python3.12/ctypes/__init__.py:379: in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: dlopen(/nix/store/c5jahf88clglgmmbg9iwdyla0bnrbck0-unrar-7.1.10/lib/libunrar.dylib, 0x0006): tried: &#x27;/nix/store/c5jahf88clglgmmbg9iwdyla0bnrbck0-unrar-7.1.10/lib/libunrar.dylib&#x27; (no such file)
=========================== short test summary info ============================
ERROR unrar/tests/test_rarfile.py - OSError: dlopen(/nix/store/c5jahf88clglgmmbg9iwdyla0bnrbck0-unrar-7.1.10/li...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.41s ===============================</pre>

python313Packages.python-unrar
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting unrar/tests/test_rarfile.py _________________
unrar/tests/test_rarfile.py:22: in &lt;module&gt;
    from unrar.rarfile import (
unrar/rarfile.py:26: in &lt;module&gt;
    from unrar import unrarlib
unrar/unrarlib.py:54: in &lt;module&gt;
    unrarlib = ctypes.cdll.LoadLibrary(lib_path)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/ctypes/__init__.py:471: in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
/nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/ctypes/__init__.py:390: in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: dlopen(/nix/store/c5jahf88clglgmmbg9iwdyla0bnrbck0-unrar-7.1.10/lib/libunrar.dylib, 0x0006): tried: &#x27;/nix/store/c5jahf88clglgmmbg9iwdyla0bnrbck0-unrar-7.1.10/lib/libunrar.dylib&#x27; (no such file)
=========================== short test summary info ============================
ERROR unrar/tests/test_rarfile.py - OSError: dlopen(/nix/store/c5jahf88clglgmmbg9iwdyla0bnrbck0-unrar-7.1.10/li...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.39s ===============================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- gamma-launcher
- gamma-launcher.dist
- python312Packages.python-unrar
- python312Packages.python-unrar.dist
- python313Packages.python-unrar
- python313Packages.python-unrar.dist

---

Error logs: `aarch64-darwin`

python312Packages.python-unrar
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting unrar/tests/test_rarfile.py _________________
unrar/tests/test_rarfile.py:22: in &lt;module&gt;
    from unrar.rarfile import (
unrar/rarfile.py:26: in &lt;module&gt;
    from unrar import unrarlib
unrar/unrarlib.py:54: in &lt;module&gt;
    unrarlib = ctypes.cdll.LoadLibrary(lib_path)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/ctypes/__init__.py:460: in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
/nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/lib/python3.12/ctypes/__init__.py:379: in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: dlopen(/nix/store/w4a2p9ixpjvzzpx36yiw1jds8fyq7fhp-unrar-7.1.10/lib/libunrar.dylib, 0x0006): tried: &#x27;/nix/store/w4a2p9ixpjvzzpx36yiw1jds8fyq7fhp-unrar-7.1.10/lib/libunrar.dylib&#x27; (no such file)
=========================== short test summary info ============================
ERROR unrar/tests/test_rarfile.py - OSError: dlopen(/nix/store/w4a2p9ixpjvzzpx36yiw1jds8fyq7fhp-unrar-7.1.10/li...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.11s ===============================</pre>

python313Packages.python-unrar
<pre>==================================== ERRORS ====================================
_________________ ERROR collecting unrar/tests/test_rarfile.py _________________
unrar/tests/test_rarfile.py:22: in &lt;module&gt;
    from unrar.rarfile import (
unrar/rarfile.py:26: in &lt;module&gt;
    from unrar import unrarlib
unrar/unrarlib.py:54: in &lt;module&gt;
    unrarlib = ctypes.cdll.LoadLibrary(lib_path)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/ctypes/__init__.py:471: in LoadLibrary
    return self._dlltype(name)
           ^^^^^^^^^^^^^^^^^^^
/nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/lib/python3.13/ctypes/__init__.py:390: in __init__
    self._handle = _dlopen(self._name, mode)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^
E   OSError: dlopen(/nix/store/w4a2p9ixpjvzzpx36yiw1jds8fyq7fhp-unrar-7.1.10/lib/libunrar.dylib, 0x0006): tried: &#x27;/nix/store/w4a2p9ixpjvzzpx36yiw1jds8fyq7fhp-unrar-7.1.10/lib/libunrar.dylib&#x27; (no such file)
=========================== short test summary info ============================
ERROR unrar/tests/test_rarfile.py - OSError: dlopen(/nix/store/w4a2p9ixpjvzzpx36yiw1jds8fyq7fhp-unrar-7.1.10/li...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.11s ===============================</pre>

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
