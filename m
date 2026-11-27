From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylama: use gitMinimal
Date: Fri, 27 Nov 2026 23:10:41 +0000
Message-ID: <593971.c7229934076@nixpkgs.nixlore.dev>
In-Reply-To: <593971@nixpkgs.nixlore.dev>
References: <593971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593971#issuecomment-7229934076
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593971 --package python3Packages.pylama --package python3Packages.isort --package python3Packages.pylama.tests --package python3Packages.flake8-import-order`
Commit: `aadb30cd9768734d76b7c723e9bfb18466273830`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python3Packages.pylama.tests.check

  ✅ 3 packages built:

- python3Packages.pylama
- python3Packages.isort
- python3Packages.flake8-import-order

---

python3Packages.pylama.tests.check
<pre>plugins: pylama-8.4.1
collected 3 items / 1 error

==================================== ERRORS ====================================
__________________ ERROR collecting tests/test_config_toml.py __________________
ImportError while importing test module &#x27;/build/source/tests/test_config_toml.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/y40f5jb7l7kgf4l118qzg3k14xy86f9i-python3-3.14.10/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_config_toml.py:5: in &lt;module&gt;
    from pylama import config_toml
pylama/config_toml.py:3: in &lt;module&gt;
    import toml
E   ModuleNotFoundError: No module named &#x27;toml&#x27;
=========================== short test summary info ============================
ERROR tests/test_config_toml.py
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.02s ===============================</pre>
