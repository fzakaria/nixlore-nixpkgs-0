From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava-dashboards: init at 0.0.0.dev20250929
Date: Thu, 14 Aug 2025 08:23:00 +0000
Message-ID: <432770.c3187451585@nixpkgs.nixlore.dev>
In-Reply-To: <432770@nixpkgs.nixlore.dev>
References: <432770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432770#issuecomment-3187451585
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432770`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16959758060

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.fava-dashboards
- python312Packages.fava-dashboards.dist
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist

---

Error logs: `x86_64-linux`

python312Packages.fava-dashboards
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/r3v4bhq9dgz39bin1wi164w5qzxzr0xq-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/08ibs2v6na71nn2vdhzcpwwfpn7plfjk-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/08ibs2v6na71nn2vdhzcpwwfpn7plfjk-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
  File "/nix/store/08ibs2v6na71nn2vdhzcpwwfpn7plfjk-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/08ibs2v6na71nn2vdhzcpwwfpn7plfjk-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/08ibs2v6na71nn2vdhzcpwwfpn7plfjk-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.fava-dashboards
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/22zh65h7is3ib0vqg768ynmpgb0b1wd4-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/22zh65h7is3ib0vqg768ynmpgb0b1wd4-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/22zh65h7is3ib0vqg768ynmpgb0b1wd4-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/22zh65h7is3ib0vqg768ynmpgb0b1wd4-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/22zh65h7is3ib0vqg768ynmpgb0b1wd4-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.fava-dashboards
- python312Packages.fava-dashboards.dist
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist

---

Error logs: `aarch64-linux`

python312Packages.fava-dashboards
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pm7qn4b2r6jfwp62rljdqpqhv69zmwm3-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdx5v556cv337wyirs5hhm3ynvsa7gk3-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdx5v556cv337wyirs5hhm3ynvsa7gk3-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
  File "/nix/store/xdx5v556cv337wyirs5hhm3ynvsa7gk3-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/xdx5v556cv337wyirs5hhm3ynvsa7gk3-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xdx5v556cv337wyirs5hhm3ynvsa7gk3-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.fava-dashboards
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/zfy7bbzm285jksp6bpvqxqciq3939a4p-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zfy7bbzm285jksp6bpvqxqciq3939a4p-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/zfy7bbzm285jksp6bpvqxqciq3939a4p-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/zfy7bbzm285jksp6bpvqxqciq3939a4p-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/zfy7bbzm285jksp6bpvqxqciq3939a4p-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.fava-dashboards
- python312Packages.fava-dashboards.dist
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist

---

Error logs: `x86_64-darwin`

python312Packages.fava-dashboards
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zfgvm3991jd0vxh101a7fljxac2fkr52-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ljqql8a141qlhgzcdy80rngxfyqw5hfn-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ljqql8a141qlhgzcdy80rngxfyqw5hfn-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
  File "/nix/store/ljqql8a141qlhgzcdy80rngxfyqw5hfn-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/ljqql8a141qlhgzcdy80rngxfyqw5hfn-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ljqql8a141qlhgzcdy80rngxfyqw5hfn-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.fava-dashboards
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/34h3dfkvjgmn4frxif93d15valdjiqgn-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/34h3dfkvjgmn4frxif93d15valdjiqgn-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/34h3dfkvjgmn4frxif93d15valdjiqgn-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/34h3dfkvjgmn4frxif93d15valdjiqgn-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/34h3dfkvjgmn4frxif93d15valdjiqgn-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.fava-dashboards
- python312Packages.fava-dashboards.dist
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist

---

Error logs: `aarch64-darwin`

python312Packages.fava-dashboards
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6br9rqf8kpjhjji34zbndznl2lr5rf5w-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5siwpa0sqjhz2v109ak775hj7n82rin4-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5siwpa0sqjhz2v109ak775hj7n82rin4-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
  File "/nix/store/5siwpa0sqjhz2v109ak775hj7n82rin4-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/5siwpa0sqjhz2v109ak775hj7n82rin4-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5siwpa0sqjhz2v109ak775hj7n82rin4-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.fava-dashboards
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/1qcd67s2isprpqxhphwmrffpivl8nshz-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1qcd67s2isprpqxhphwmrffpivl8nshz-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/1qcd67s2isprpqxhphwmrffpivl8nshz-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/1qcd67s2isprpqxhphwmrffpivl8nshz-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/1qcd67s2isprpqxhphwmrffpivl8nshz-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/metadata/core.py", line 260, in _get_version
    raise ValueError(message) from None
ValueError: Invalid version `0-unstable-2025-08-11` from source `vcs`, see https://peps.python.org/pep-0440/

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
