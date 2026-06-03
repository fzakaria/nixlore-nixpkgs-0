From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.atomicwrites: migrate to pyproject
Date: Wed, 03 Jun 2026 15:53:37 +0000
Message-ID: <527603.c4614270765@nixpkgs.nixlore.dev>
In-Reply-To: <527603@nixpkgs.nixlore.dev>
References: <527603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527603#issuecomment-4614270765
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527603`
Commit: [`c4986380de32a4b6d5c2c9fcdff01633dc0f282a`](https://github.com/NixOS/nixpkgs/commit/c4986380de32a4b6d5c2c9fcdff01633dc0f282a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4986380de32a4b6d5c2c9fcdff01633dc0f282a..pull/527603/head))
Merge: [`a54b070a90a6bf053d7969e4d6ba49dd16d5f4da`](https://github.com/NixOS/nixpkgs/commit/a54b070a90a6bf053d7969e4d6ba49dd16d5f4da)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26893209844

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 4 packages failed to build:

- python313Packages.md-toc
- python313Packages.md-toc.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

  :white_check_mark: 49 packages built:

- corrscope
- corrscope.dist
- khal
- khal.dist
- khal.doc
- khal.man
- python-matter-server
- python-matter-server.dist
- python313Packages.atomicwrites
- python313Packages.atomicwrites.dist
- python313Packages.fpyutils
- python313Packages.fpyutils.dist
- python313Packages.mkdocs-gen-files
- python313Packages.mkdocs-gen-files.dist
- python313Packages.mkdocs-literate-nav
- python313Packages.mkdocs-literate-nav.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.pyrainbird
- python313Packages.pyrainbird.dist
- python313Packages.pytest-golden
- python313Packages.pytest-golden.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- vdirsyncer (python313Packages.vdirsyncer)
- vdirsyncer.dist (python313Packages.vdirsyncer.dist)
- python314Packages.atomicwrites
- python314Packages.atomicwrites.dist
- python314Packages.fpyutils
- python314Packages.fpyutils.dist
- python314Packages.mkdocs-gen-files
- python314Packages.mkdocs-gen-files.dist
- python314Packages.mkdocs-literate-nav
- python314Packages.mkdocs-literate-nav.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.pyrainbird
- python314Packages.pyrainbird.dist
- python314Packages.pytest-golden
- python314Packages.pytest-golden.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.vdirsyncer
- python314Packages.vdirsyncer.dist
- tests.home-assistant-components.rainbird

---

Error logs: `x86_64-linux`

python313Packages.md-toc
<pre>configfile: pyproject.toml
plugins: pyfakefs-6.0.0
collecting ...
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/build/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.64s ===============================</pre>

python314Packages.md-toc
<pre>configfile: pyproject.toml
plugins: pyfakefs-6.0.0
collecting ...
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/build/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/zrx2128nk8aadnvhjc3n8za9hw08hqx9-python3-3.14.4/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.50s ===============================</pre>

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 4 packages failed to build:

- python313Packages.md-toc
- python313Packages.md-toc.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist

  :white_check_mark: 49 packages built:

- corrscope
- corrscope.dist
- khal
- khal.dist
- khal.doc
- khal.man
- python-matter-server
- python-matter-server.dist
- python313Packages.atomicwrites
- python313Packages.atomicwrites.dist
- python313Packages.fpyutils
- python313Packages.fpyutils.dist
- python313Packages.mkdocs-gen-files
- python313Packages.mkdocs-gen-files.dist
- python313Packages.mkdocs-literate-nav
- python313Packages.mkdocs-literate-nav.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python313Packages.pyrainbird
- python313Packages.pyrainbird.dist
- python313Packages.pytest-golden
- python313Packages.pytest-golden.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- vdirsyncer (python313Packages.vdirsyncer)
- vdirsyncer.dist (python313Packages.vdirsyncer.dist)
- python314Packages.atomicwrites
- python314Packages.atomicwrites.dist
- python314Packages.fpyutils
- python314Packages.fpyutils.dist
- python314Packages.mkdocs-gen-files
- python314Packages.mkdocs-gen-files.dist
- python314Packages.mkdocs-literate-nav
- python314Packages.mkdocs-literate-nav.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist
- python314Packages.pyrainbird
- python314Packages.pyrainbird.dist
- python314Packages.pytest-golden
- python314Packages.pytest-golden.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- python314Packages.spyder
- python314Packages.spyder.dist
- python314Packages.vdirsyncer
- python314Packages.vdirsyncer.dist
- tests.home-assistant-components.rainbird

---

Error logs: `aarch64-linux`

python313Packages.md-toc
<pre>configfile: pyproject.toml
plugins: pyfakefs-6.0.0
collecting ...
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/build/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.22s ===============================</pre>

python314Packages.md-toc
<pre>configfile: pyproject.toml
plugins: pyfakefs-6.0.0
collecting ...
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/build/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/rl4kma7jrdrmy725x7369n7wlmdy9is6-python3-3.14.4/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.26s ===============================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 10 packages failed to build:

- corrscope
- corrscope.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist

  :white_check_mark: 32 packages built:

- khal
- khal.dist
- khal.doc
- khal.man
- python313Packages.atomicwrites
- python313Packages.atomicwrites.dist
- python313Packages.fpyutils
- python313Packages.fpyutils.dist
- python313Packages.mkdocs-gen-files
- python313Packages.mkdocs-gen-files.dist
- python313Packages.mkdocs-literate-nav
- python313Packages.mkdocs-literate-nav.dist
- python313Packages.pyrainbird
- python313Packages.pyrainbird.dist
- python313Packages.pytest-golden
- python313Packages.pytest-golden.dist
- vdirsyncer (python313Packages.vdirsyncer)
- vdirsyncer.dist (python313Packages.vdirsyncer.dist)
- python314Packages.atomicwrites
- python314Packages.atomicwrites.dist
- python314Packages.fpyutils
- python314Packages.fpyutils.dist
- python314Packages.mkdocs-gen-files
- python314Packages.mkdocs-gen-files.dist
- python314Packages.mkdocs-literate-nav
- python314Packages.mkdocs-literate-nav.dist
- python314Packages.pyrainbird
- python314Packages.pyrainbird.dist
- python314Packages.pytest-golden
- python314Packages.pytest-golden.dist
- python314Packages.vdirsyncer
- python314Packages.vdirsyncer.dist

---

Error logs: `x86_64-darwin`

python313Packages.md-toc
<pre>collecting ...
collecting 0 items
collecting 0 items / 1 error
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/nix/build/nix-5586-1306361766/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 2.25s ===============================</pre>

python313Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 9.67s =========================</pre>

python314Packages.md-toc
<pre>plugins: pyfakefs-6.0.0
collecting ...
collecting 0 items / 1 error
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/nix/build/nix-5586-1306361772/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.72s ===============================</pre>

python314Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 1.82s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- matrix-commander
- matrix-commander.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist

  :x: 10 packages failed to build:

- corrscope
- corrscope.dist
- python313Packages.md-toc
- python313Packages.md-toc.dist
- python313Packages.mkdocs-section-index
- python313Packages.mkdocs-section-index.dist
- python314Packages.md-toc
- python314Packages.md-toc.dist
- python314Packages.mkdocs-section-index
- python314Packages.mkdocs-section-index.dist

  :white_check_mark: 32 packages built:

- khal
- khal.dist
- khal.doc
- khal.man
- python313Packages.atomicwrites
- python313Packages.atomicwrites.dist
- python313Packages.fpyutils
- python313Packages.fpyutils.dist
- python313Packages.mkdocs-gen-files
- python313Packages.mkdocs-gen-files.dist
- python313Packages.mkdocs-literate-nav
- python313Packages.mkdocs-literate-nav.dist
- python313Packages.pyrainbird
- python313Packages.pyrainbird.dist
- python313Packages.pytest-golden
- python313Packages.pytest-golden.dist
- vdirsyncer (python313Packages.vdirsyncer)
- vdirsyncer.dist (python313Packages.vdirsyncer.dist)
- python314Packages.atomicwrites
- python314Packages.atomicwrites.dist
- python314Packages.fpyutils
- python314Packages.fpyutils.dist
- python314Packages.mkdocs-gen-files
- python314Packages.mkdocs-gen-files.dist
- python314Packages.mkdocs-literate-nav
- python314Packages.mkdocs-literate-nav.dist
- python314Packages.pyrainbird
- python314Packages.pyrainbird.dist
- python314Packages.pytest-golden
- python314Packages.pytest-golden.dist
- python314Packages.vdirsyncer
- python314Packages.vdirsyncer.dist

---

Error logs: `aarch64-darwin`

python313Packages.md-toc
<pre>configfile: pyproject.toml
plugins: pyfakefs-6.0.0
collecting ...
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/nix/build/nix-2732-669876218/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.18s ===============================</pre>

python313Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 0.63s =========================</pre>

python314Packages.md-toc
<pre>configfile: pyproject.toml
plugins: pyfakefs-6.0.0
collecting ...
collected 27 items / 1 error

==================================== ERRORS ====================================
___________________ ERROR collecting md_toc/tests/fuzzer.py ____________________
ImportError while importing test module &#x27;/nix/build/nix-2732-669876224/source/md_toc/tests/fuzzer.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
md_toc/tests/fuzzer.py:22: in &lt;module&gt;
    import atheris
E   ModuleNotFoundError: No module named &#x27;atheris&#x27;
=========================== short test summary info ============================
ERROR md_toc/tests/fuzzer.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.17s ===============================</pre>

python314Packages.mkdocs-section-index
<pre>ERROR tests/test_integration.py::test_nav_basic[readthedocs-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_basic[material-features3-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features0-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features1-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-True] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_integration.py::test_nav_nested_tabs_2[material-features2-False] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
======================== 16 passed, 20 errors in 0.48s =========================</pre>
