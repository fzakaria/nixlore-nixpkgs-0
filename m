From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.scipp: fix 2 upstream issues
Date: Thu, 30 Jul 2026 09:29:50 +0000
Message-ID: <546622.c5129066149@nixpkgs.nixlore.dev>
In-Reply-To: <546622@nixpkgs.nixlore.dev>
References: <546622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546622#issuecomment-5129066149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546622`
Commit: `1d00f7ae8b9a5bdfa415bfc8900181b4558ed821`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.sciline
- python313Packages.scippneutron
- python314Packages.sciline
- python314Packages.scippneutron

  :white_check_mark: 8 packages built:

- python313Packages.cyclebane
- python313Packages.plopp
- python313Packages.scipp
- python313Packages.scippnexus
- python314Packages.cyclebane
- python314Packages.plopp
- python314Packages.scipp
- python314Packages.scippnexus

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.sciline
- python313Packages.scippneutron
- python314Packages.sciline
- python314Packages.scippneutron

  :white_check_mark: 8 packages built:

- python313Packages.cyclebane
- python313Packages.plopp
- python313Packages.scipp
- python313Packages.scippnexus
- python314Packages.cyclebane
- python314Packages.plopp
- python314Packages.scipp
- python314Packages.scippnexus

---

python313Packages.sciline
<pre>cachedir: .pytest_cache
Using --randomly-seed=56607749
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: randomly-4.0.1
collecting ...
collecting 27 items / 1 error
collecting 187 items / 1 error
collected 231 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting tests/complex_workflow_test.py ________________
tests/complex_workflow_test.py:32: in &lt;module&gt;
    class Masked(sl.Scope[Run, npt.NDArray[np.float64]], npt.NDArray[np.float64]): ...
E   TypeError: metaclass conflict: the metaclass of a derived class must be a (non-strict) subclass of the metaclasses of all its bases
=========================== short test summary info ============================
ERROR tests/complex_workflow_test.py - TypeError: metaclass conflict: the metaclass of a derived class must be a (...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.92s ===============================</pre>

python314Packages.sciline
<pre>cachedir: .pytest_cache
Using --randomly-seed=2307638479
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: randomly-4.0.1
collecting ...
collecting 27 items / 1 error
collecting 172 items / 1 error
collected 231 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting tests/complex_workflow_test.py ________________
tests/complex_workflow_test.py:32: in &lt;module&gt;
    class Masked(sl.Scope[Run, npt.NDArray[np.float64]], npt.NDArray[np.float64]): ...
E   TypeError: metaclass conflict: the metaclass of a derived class must be a (non-strict) subclass of the metaclasses of all its bases
=========================== short test summary info ============================
ERROR tests/complex_workflow_test.py - TypeError: metaclass conflict: the metaclass of a derived class must be a (...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 2.02s ===============================</pre>

---

python313Packages.sciline
<pre>pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.13.14, pytest-9.1.1, pluggy-1.6.0 -- /nix/store/rry0klmcnwx2jg493w5li2p7i8q8zpdp-python3-3.13.14/bin/python3.13
cachedir: .pytest_cache
Using --randomly-seed=2981156541
rootdir: /nix/var/nix/builds/nix-66607-974429964/source
configfile: pyproject.toml
testpaths: tests
plugins: randomly-4.0.1
collected 231 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting tests/complex_workflow_test.py ________________
tests/complex_workflow_test.py:32: in &lt;module&gt;
    class Masked(sl.Scope[Run, npt.NDArray[np.float64]], npt.NDArray[np.float64]): ...
E   TypeError: metaclass conflict: the metaclass of a derived class must be a (non-strict) subclass of the metaclasses of all its bases
=========================== short test summary info ============================
ERROR tests/complex_workflow_test.py - TypeError: metaclass conflict: the metaclass of a derived class must be a (...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.42s ===============================</pre>

python314Packages.sciline
<pre>pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.14.6, pytest-9.1.1, pluggy-1.6.0 -- /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14
cachedir: .pytest_cache
Using --randomly-seed=2100027216
rootdir: /nix/var/nix/builds/nix-82678-1618341122/source
configfile: pyproject.toml
testpaths: tests
plugins: randomly-4.0.1
collected 231 items / 1 error

==================================== ERRORS ====================================
_______________ ERROR collecting tests/complex_workflow_test.py ________________
tests/complex_workflow_test.py:32: in &lt;module&gt;
    class Masked(sl.Scope[Run, npt.NDArray[np.float64]], npt.NDArray[np.float64]): ...
E   TypeError: metaclass conflict: the metaclass of a derived class must be a (non-strict) subclass of the metaclasses of all its bases
=========================== short test summary info ============================
ERROR tests/complex_workflow_test.py - TypeError: metaclass conflict: the metaclass of a derived class must be a (...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.46s ===============================</pre>
