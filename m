From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.resolvelib: 1.1.0 -> 1.2.0
Date: Sun, 24 Aug 2025 22:56:04 +0000
Message-ID: <435777.c3218431817@nixpkgs.nixlore.dev>
In-Reply-To: <435777@nixpkgs.nixlore.dev>
References: <435777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435777#issuecomment-3218431817
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435777`
Commit: `0f9dcfb70bc99c6b22ec275dcc07e92bbc0d61d9`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- ansible-later
- ansible-later.dist
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- fromager
- fromager.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 46 packages built:

- ansible (ansible_2_18, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python313Packages.ansible-core.dist)
- mcdreforged (python313Packages.mcdreforged)
- mcdreforged.dist (python313Packages.mcdreforged.dist)
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.mcdreforged
- python312Packages.mcdreforged.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.resolvelib
- python312Packages.resolvelib.dist
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python313Packages.resolvelib
- python313Packages.resolvelib.dist

---

Error logs: `x86_64-linux`

ansible-later
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 4.0.8
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built ansible_later-4.0.8-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ansible_later-4.0.8...OK
Repacking wheel as ./ansible_later-4.0.8-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ansible_later-4.0.8-py3-none-any.whl
  - jsonschema==4.23.0 not satisfied by version 4.25.0</pre>

ansible_2_16
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/r5fjzzf47pj63jmpqzhzxff6wirpixmf-ansible_core-2.16.14.tar.gz
source root is ansible_core-2.16.14
setting SOURCE_DATE_EPOCH to timestamp 1733161595 of file "ansible_core-2.16.14/test/units/vars/test_variable_manager.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in packaging/cli-doc/build.py
packaging/cli-doc/build.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python"
setuptools replace: "setuptools >= 66.1.0, <= 75.6.0"
substituteStream() in derivation python3.13-ansible-core-2.16.14: ERROR: pattern wheel\ ==\ 0.45.1 doesn't match anything in file 'pyproject.toml'</pre>

ansible_2_17
<pre>Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hzcdidw0s2yin2659a26nlf58012nkmm-ansible_core-2.17.8.tar.gz
source root is ansible_core-2.17.8
setting SOURCE_DATE_EPOCH to timestamp 1738007128 of file "ansible_core-2.17.8/test/units/vars/test_variable_manager.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in packaging/cli-doc/build.py
packaging/cli-doc/build.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python"
setuptools replace: "setuptools >= 66.1.0, <= 75.8.0"
substituteStream() in derivation python3.13-ansible-core-2.17.8: ERROR: pattern wheel\ ==\ 0.45.1 doesn't match anything in file 'pyproject.toml'</pre>

fromager
<pre>plugins: requests-mock-1.12.1
collecting ...
collected 194 items / 1 error

==================================== ERRORS ====================================
____________________ ERROR collecting tests/test_wheels.py _____________________
ImportError while importing test module '/build/source/tests/test_wheels.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_wheels.py:5: in <module>
    import wheel.cli  # type: ignore
    ^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named 'wheel.cli'
=========================== short test summary info ============================
ERROR tests/test_wheels.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.45s ===============================</pre>

python312Packages.pytest-ansible
<pre>adding 'pytest_ansible/host_manager/v213.py'
adding 'pytest_ansible/module_dispatcher/__init__.py'
adding 'pytest_ansible/module_dispatcher/v213.py'
adding 'pytest_ansible-25.6.3.dist-info/licenses/LICENSE'
adding 'pytest_ansible-25.6.3.dist-info/METADATA'
adding 'pytest_ansible-25.6.3.dist-info/WHEEL'
adding 'pytest_ansible-25.6.3.dist-info/entry_points.txt'
adding 'pytest_ansible-25.6.3.dist-info/top_level.txt'
adding 'pytest_ansible-25.6.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built pytest_ansible-25.6.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pytest_ansible-25.6.3-py3-none-any.whl
  - pytest-plus not installed
  - pytest-sugar not installed
  - pytest-xdist not installed</pre>
