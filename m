From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.meta-memcache: init at 2.0.2
Date: Sun, 19 Oct 2025 03:18:39 +0000
Message-ID: <453090.c3419174937@nixpkgs.nixlore.dev>
In-Reply-To: <453090@nixpkgs.nixlore.dev>
References: <453090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453090#issuecomment-3419174937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453090`
Commit: `abe1f193f2c04816559a32d2bf3bcdeae56c8ec2`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.meta-memcache
- python312Packages.meta-memcache.dist
- python313Packages.meta-memcache
- python313Packages.meta-memcache.dist

  :white_check_mark: 4 packages built:

- python312Packages.meta-memcache-socket
- python312Packages.meta-memcache-socket.dist
- python313Packages.meta-memcache-socket
- python313Packages.meta-memcache-socket.dist

---

Error logs: `x86_64-linux`

python312Packages.meta-memcache
<pre>    from pytest_mock import MockerFixture
E   ModuleNotFoundError: No module named &#x27;pytest_mock&#x27;
____________ ERROR collecting tests/probabilistic_hot_cache_test.py ____________
ImportError while importing test module &#x27;/build/source/tests/probabilistic_hot_cache_test.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/probabilistic_hot_cache_test.py:4: in &lt;module&gt;
    from prometheus_client import CollectorRegistry
E   ModuleNotFoundError: No module named &#x27;prometheus_client&#x27;
=========================== short test summary info ============================
ERROR tests/cache_client_test.py
ERROR tests/commands_test.py
ERROR tests/ephemeral_cache_client_test.py
ERROR tests/memcache_socket_test.py
ERROR tests/probabilistic_hot_cache_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.65s ===============================</pre>

python313Packages.meta-memcache
<pre>    from pytest_mock import MockerFixture
E   ModuleNotFoundError: No module named &#x27;pytest_mock&#x27;
____________ ERROR collecting tests/probabilistic_hot_cache_test.py ____________
ImportError while importing test module &#x27;/build/source/tests/probabilistic_hot_cache_test.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/probabilistic_hot_cache_test.py:4: in &lt;module&gt;
    from prometheus_client import CollectorRegistry
E   ModuleNotFoundError: No module named &#x27;prometheus_client&#x27;
=========================== short test summary info ============================
ERROR tests/cache_client_test.py
ERROR tests/commands_test.py
ERROR tests/ephemeral_cache_client_test.py
ERROR tests/memcache_socket_test.py
ERROR tests/probabilistic_hot_cache_test.py
!!!!!!!!!!!!!!!!!!! Interrupted: 5 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 5 errors in 0.62s ===============================</pre>
