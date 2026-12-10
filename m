From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud updates
Date: Thu, 10 Dec 2026 20:05:11 +0000
Message-ID: <600394.c7598844387@nixpkgs.nixlore.dev>
In-Reply-To: <600394@nixpkgs.nixlore.dev>
References: <600394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600394#issuecomment-7598844387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600394 --additional-package nextcloud33.tests --additional-package nextcloud35.tests --additional-package nextcloud34.tests`
Commit: `a31ba36fddbccd220769f1b0d3cb973ccf008fab`

---
### `x86_64-linux`

  ❌ 15 packages failed to build:

- nextcloud33.tests.with-declarative-redis-and-secrets
- nextcloud33.tests.with-mail
- nextcloud33.tests.with-postgresql-and-redis
- nextcloud33.tests.with-mysql-and-memcached
- nextcloud33.tests.with-objectstore
- nextcloud34.tests.with-declarative-redis-and-secrets
- nextcloud34.tests.with-mail
- nextcloud34.tests.with-mysql-and-memcached
- nextcloud34.tests.with-postgresql-and-redis
- nextcloud34.tests.with-objectstore
- nextcloud35.tests.with-mail
- nextcloud35.tests.with-declarative-redis-and-secrets
- nextcloud35.tests.with-postgresql-and-redis
- nextcloud35.tests.with-mysql-and-memcached
- nextcloud35.tests.with-objectstore

  ✅ 9 tests built:

- nextcloud33.tests.home-bindmout
- nextcloud33.tests.home-mount
- nextcloud33.tests.basic
- nextcloud34.tests.home-bindmout
- nextcloud34.tests.basic
- nextcloud34.tests.home-mount
- nextcloud35.tests.home-bindmout
- nextcloud35.tests.home-mount
- nextcloud35.tests.basic

  ✅ 3 packages built:

- nextcloud33
- nextcloud34
- nextcloud35

---

Error logs: `x86_64-linux`

nextcloud33.tests.with-declarative-redis-and-secrets
<pre>[0.09s] !!!         ^^^^^^^^^^^^^^^^
[0.09s] !!!     ...&lt;2 lines&gt;...
[0.09s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.09s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.09s] !!!     )
[0.09s] !!!     ^
[0.09s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.09s] !!!     container_pid = self.get_systemd_process
[0.09s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.09s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.09s] !!!     val = self.func(instance)
[0.09s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.09s] !!!     raise MachineError(
[0.09s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.09s] !!!     )
[0.09s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.09s] cleanup
[0.09s] kill NspawnMachine (pid 55)
[0.09s] kill NspawnMachine (pid 54)
[0.09s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud33.tests.with-mail
<pre>[0.45s] !!!     ...&lt;2 lines&gt;...
[0.45s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.45s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.45s] !!!     )
[0.45s] !!!     ^
[0.45s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.45s] !!!     container_pid = self.get_systemd_process
[0.45s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.45s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.45s] !!!     val = self.func(instance)
[0.45s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.45s] !!!     raise MachineError(
[0.45s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.45s] !!!     )
[0.45s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.45s] cleanup
[0.45s] kill NspawnMachine (pid 53)
[0.45s] kill NspawnMachine (pid 57)
[0.45s] kill NspawnMachine (pid 61)
[0.45s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud33.tests.with-postgresql-and-redis
<pre>[0.14s] !!!         ^^^^^^^^^^^^^^^^
[0.14s] !!!     ...&lt;2 lines&gt;...
[0.14s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.14s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.14s] !!!     )
[0.14s] !!!     ^
[0.14s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.14s] !!!     container_pid = self.get_systemd_process
[0.14s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.14s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.14s] !!!     val = self.func(instance)
[0.14s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.14s] !!!     raise MachineError(
[0.14s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.14s] !!!     )
[0.14s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.14s] cleanup
[0.14s] kill NspawnMachine (pid 55)
[0.14s] kill NspawnMachine (pid 54)
[0.14s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud33.tests.with-mysql-and-memcached
<pre>[0.30s] !!!         ^^^^^^^^^^^^^^^^
[0.30s] !!!     ...&lt;2 lines&gt;...
[0.30s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.30s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.30s] !!!     )
[0.30s] !!!     ^
[0.30s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.30s] !!!     container_pid = self.get_systemd_process
[0.30s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.30s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.30s] !!!     val = self.func(instance)
[0.30s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.30s] !!!     raise MachineError(
[0.30s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.30s] !!!     )
[0.30s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.30s] cleanup
[0.30s] kill NspawnMachine (pid 53)
[0.30s] kill NspawnMachine (pid 55)
[0.31s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud33.tests.with-objectstore
<pre>[0.19s] !!!         command=command,
[0.19s] !!!         ^^^^^^^^^^^^^^^^
[0.19s] !!!     ...&lt;2 lines&gt;...
[0.19s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.19s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.19s] !!!     )
[0.19s] !!!     ^
[0.19s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.19s] !!!     container_pid = self.get_systemd_process
[0.19s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.19s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.19s] !!!     val = self.func(instance)
[0.19s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.19s] !!!     raise MachineError(
[0.19s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.19s] !!!     )
[0.19s] !!! test_driver.errors.MachineError: garage: systemd-nspawn process exited unexpectedly
[0.19s] cleanup
[0.19s] kill NspawnMachine (pid 52)
[0.19s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud34.tests.with-declarative-redis-and-secrets
<pre>[0.11s] !!!         ^^^^^^^^^^^^^^^^
[0.11s] !!!     ...&lt;2 lines&gt;...
[0.11s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.11s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.11s] !!!     )
[0.11s] !!!     ^
[0.11s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.11s] !!!     container_pid = self.get_systemd_process
[0.11s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.11s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.11s] !!!     val = self.func(instance)
[0.11s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.11s] !!!     raise MachineError(
[0.11s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.11s] !!!     )
[0.11s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.11s] cleanup
[0.11s] kill NspawnMachine (pid 54)
[0.11s] kill NspawnMachine (pid 55)
[0.11s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud34.tests.with-mail
<pre>  File &quot;/nix/store/knhjbamsdmwbl1lggigfgbf3shi3y6pd-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py&quot;, line 280, in main
    run(
  File &quot;/nix/store/knhjbamsdmwbl1lggigfgbf3shi3y6pd-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py&quot;, line 187, in run
    stack.enter_context(
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/contextlib.py&quot;, line 530, in enter_context
    result = _enter(cm)
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/knhjbamsdmwbl1lggigfgbf3shi3y6pd-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py&quot;, line 135, in mk_veth
    with ensure_vlan_bridge(vlan) as bridge_name:
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/knhjbamsdmwbl1lggigfgbf3shi3y6pd-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py&quot;, line 81, in ensure_vlan_bridge
    run_ip(&quot;link&quot;, &quot;add&quot;, bridge_name, &quot;type&quot;, &quot;bridge&quot;)
  File &quot;/nix/store/knhjbamsdmwbl1lggigfgbf3shi3y6pd-run-nspawn-1.0/lib/python3.14/site-packages/run_nspawn/__init__.py&quot;, line 27, in run_ip
    subprocess.run(
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/ssrpzwlzshz10flavy5xavbq5i6lhsjs-iproute2-7.3.0/bin/ip&#x27;, &#x27;link&#x27;, &#x27;add&#x27;, &#x27;br1&#x27;, &#x27;type&#x27;, &#x27;bridge&#x27;]&#x27; returned non-zero exit status 2.
[0.27s] (finished: cleanup, in 0.07 seconds)</pre>

nextcloud34.tests.with-mysql-and-memcached
<pre>[0.42s] !!!         ^^^^^^^^^^^^^^^^
[0.42s] !!!     ...&lt;2 lines&gt;...
[0.42s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.42s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.42s] !!!     )
[0.42s] !!!     ^
[0.42s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.42s] !!!     container_pid = self.get_systemd_process
[0.42s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.42s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.42s] !!!     val = self.func(instance)
[0.42s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.42s] !!!     raise MachineError(
[0.42s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.42s] !!!     )
[0.42s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.42s] cleanup
[0.42s] kill NspawnMachine (pid 53)
[0.42s] kill NspawnMachine (pid 55)
[0.42s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud34.tests.with-postgresql-and-redis
<pre>[0.13s] !!!         ^^^^^^^^^^^^^^^^
[0.13s] !!!     ...&lt;2 lines&gt;...
[0.13s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.13s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.13s] !!!     )
[0.13s] !!!     ^
[0.13s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.13s] !!!     container_pid = self.get_systemd_process
[0.13s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.13s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.13s] !!!     val = self.func(instance)
[0.13s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.13s] !!!     raise MachineError(
[0.13s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.13s] !!!     )
[0.13s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.13s] cleanup
[0.13s] kill NspawnMachine (pid 54)
[0.13s] kill NspawnMachine (pid 55)
[0.13s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud34.tests.with-objectstore
<pre>[0.36s] !!!         command=command,
[0.36s] !!!         ^^^^^^^^^^^^^^^^
[0.36s] !!!     ...&lt;2 lines&gt;...
[0.36s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.36s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.36s] !!!     )
[0.36s] !!!     ^
[0.36s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.36s] !!!     container_pid = self.get_systemd_process
[0.36s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.36s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.36s] !!!     val = self.func(instance)
[0.36s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.36s] !!!     raise MachineError(
[0.36s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.36s] !!!     )
[0.36s] !!! test_driver.errors.MachineError: garage: systemd-nspawn process exited unexpectedly
[0.36s] cleanup
[0.36s] kill NspawnMachine (pid 52)
[0.36s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud35.tests.with-mail
<pre>[0.42s] !!!     ...&lt;2 lines&gt;...
[0.42s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.42s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.42s] !!!     )
[0.42s] !!!     ^
[0.42s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.42s] !!!     container_pid = self.get_systemd_process
[0.42s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.42s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.42s] !!!     val = self.func(instance)
[0.42s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.42s] !!!     raise MachineError(
[0.42s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.42s] !!!     )
[0.42s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.42s] cleanup
[0.42s] kill NspawnMachine (pid 53)
[0.42s] kill NspawnMachine (pid 55)
[0.42s] kill NspawnMachine (pid 61)
[0.42s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud35.tests.with-declarative-redis-and-secrets
<pre>[0.13s] !!!         ^^^^^^^^^^^^^^^^
[0.13s] !!!     ...&lt;2 lines&gt;...
[0.13s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.13s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.13s] !!!     )
[0.13s] !!!     ^
[0.13s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.13s] !!!     container_pid = self.get_systemd_process
[0.13s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.13s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.13s] !!!     val = self.func(instance)
[0.13s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.13s] !!!     raise MachineError(
[0.13s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.13s] !!!     )
[0.13s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.13s] cleanup
[0.13s] kill NspawnMachine (pid 54)
[0.13s] kill NspawnMachine (pid 56)
[0.13s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud35.tests.with-postgresql-and-redis
<pre>[0.23s] !!!         ^^^^^^^^^^^^^^^^
[0.23s] !!!     ...&lt;2 lines&gt;...
[0.23s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.23s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.23s] !!!     )
[0.23s] !!!     ^
[0.23s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.23s] !!!     container_pid = self.get_systemd_process
[0.23s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.23s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.23s] !!!     val = self.func(instance)
[0.23s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.23s] !!!     raise MachineError(
[0.23s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.23s] !!!     )
[0.23s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.23s] cleanup
[0.23s] kill NspawnMachine (pid 54)
[0.23s] kill NspawnMachine (pid 55)
[0.23s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud35.tests.with-mysql-and-memcached
<pre>[0.18s] !!!         ^^^^^^^^^^^^^^^^
[0.18s] !!!     ...&lt;2 lines&gt;...
[0.18s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.18s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.18s] !!!     )
[0.18s] !!!     ^
[0.18s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.18s] !!!     container_pid = self.get_systemd_process
[0.18s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.18s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.18s] !!!     val = self.func(instance)
[0.18s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.18s] !!!     raise MachineError(
[0.18s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.18s] !!!     )
[0.18s] !!! test_driver.errors.MachineError: nextcloud: systemd-nspawn process exited unexpectedly
[0.18s] cleanup
[0.18s] kill NspawnMachine (pid 54)
[0.18s] kill NspawnMachine (pid 55)
[0.18s] (finished: cleanup, in 0.00 seconds)</pre>

nextcloud35.tests.with-objectstore
<pre>[0.34s] !!!         command=command,
[0.34s] !!!         ^^^^^^^^^^^^^^^^
[0.34s] !!!     ...&lt;2 lines&gt;...
[0.34s] !!!         timeout=as_timedelta(timeout) if timeout is not None else None,
[0.34s] !!!         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[0.34s] !!!     )
[0.34s] !!!     ^
[0.34s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2065, in _execute
[0.34s] !!!     container_pid = self.get_systemd_process
[0.34s] !!!                     ^^^^^^^^^^^^^^^^^^^^^^^^
[0.34s] !!!   File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/functools.py&quot;, line 1126, in __get__
[0.34s] !!!     val = self.func(instance)
[0.34s] !!!   File &quot;/nix/store/x2697d69zsyw13m7yz9jnsmiyk2z732n-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 2035, in get_systemd_process
[0.34s] !!!     raise MachineError(
[0.34s] !!!         f&quot;{self.name}: systemd-nspawn process exited unexpectedly&quot;
[0.34s] !!!     )
[0.34s] !!! test_driver.errors.MachineError: garage: systemd-nspawn process exited unexpectedly
[0.34s] cleanup
[0.34s] kill NspawnMachine (pid 52)
[0.34s] (finished: cleanup, in 0.00 seconds)</pre>
