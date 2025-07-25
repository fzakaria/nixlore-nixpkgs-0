From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 11.7.0 -> 11.8.0
Date: Fri, 25 Jul 2025 05:31:36 +0000
Message-ID: <428104.c3116454983@nixpkgs.nixlore.dev>
In-Reply-To: <428104@nixpkgs.nixlore.dev>
References: <428104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428104#issuecomment-3116454983
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428104`
Commit: `2b2cc09e9437fb58d2f34df86ee73acc2163ef57`

---
### `x86_64-darwin`

  :x: 10 packages failed to build:

- ansible-doctor
- ansible-doctor.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 42 packages built:

- ansible (ansible_2_18, python313Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible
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
- python312Packages.ansible.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- ansible-doctor
- ansible-doctor.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 42 packages built:

- ansible (ansible_2_18, python313Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python313Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible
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
- python312Packages.ansible.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---

Error logs: `x86_64-darwin`

python312Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: 'b.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: 'c.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: 'd.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_extra_yaml
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/base.py:1358: UserWarning: The use of YAML var is deprecated, please define multiple filepaths instead: e.g: SETTINGS_FILE_FOR_DYNACONF = 'settings.py,settings.yaml,settings.toml' or INCLUDES_FOR_DYNACONF=['path.toml', 'folder/*']
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == 'From development env'
================= 1 failed, 404 passed, 121 warnings in 8.42s ==================</pre>

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.44s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.82s call     tests/unit/test_unit.py::test_for_params
0.48s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.21s call     tests/test_fixtures.py::test_ansible_adhoc
0.10s call     tests/test_fixtures.py::test_ansible_module
0.10s call     tests/test_fixtures.py::test_localhost
0.06s call     tests/test_host_manager.py::test_host_manager_len[True]
0.04s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.04s call     tests/test_params.py::test_param_requires_value[--module-path]
0.04s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.04s call     tests/test_params.py::test_plugin_help
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 3.00s ============</pre>

python313Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: 'b.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: 'c.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: 'd.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_extra_yaml
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/base.py:1358: UserWarning: The use of YAML var is deprecated, please define multiple filepaths instead: e.g: SETTINGS_FILE_FOR_DYNACONF = 'settings.py,settings.yaml,settings.toml' or INCLUDES_FOR_DYNACONF=['path.toml', 'folder/*']
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == 'From development env'
================= 1 failed, 404 passed, 121 warnings in 10.66s =================</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.42s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.73s call     tests/unit/test_unit.py::test_for_params
0.45s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.21s call     tests/test_fixtures.py::test_ansible_adhoc
0.10s call     tests/test_fixtures.py::test_localhost
0.10s call     tests/test_fixtures.py::test_ansible_module
0.06s call     tests/test_host_manager.py::test_host_manager_len[True]
0.04s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.04s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.04s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 2.61s ============</pre>

---

Error logs: `aarch64-darwin`

python312Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: 'b.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: 'c.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: 'd.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_extra_yaml
  /nix/var/nix/builds/nix-build-python3.12-dynaconf-3.2.11.drv-0/source/dynaconf/base.py:1358: UserWarning: The use of YAML var is deprecated, please define multiple filepaths instead: e.g: SETTINGS_FILE_FOR_DYNACONF = 'settings.py,settings.yaml,settings.toml' or INCLUDES_FOR_DYNACONF=['path.toml', 'folder/*']
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == 'From development env'
================= 1 failed, 404 passed, 121 warnings in 7.88s ==================</pre>

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.24s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.43s call     tests/unit/test_unit.py::test_for_params
0.26s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.17s call     tests/test_fixtures.py::test_ansible_adhoc
0.08s call     tests/test_fixtures.py::test_ansible_module
0.07s call     tests/test_fixtures.py::test_localhost
0.04s call     tests/test_host_manager.py::test_host_manager_len[True]
0.04s call     tests/test_params.py::test_param_requires_value[--module-path]
0.03s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.03s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 1.83s ============</pre>

python313Packages.dynaconf
<pre>tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: a.yaml :[Errno 2] No such file or directory: 'a.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: b.yml :[Errno 2] No such file or directory: 'b.yml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: c.yaml :[Errno 2] No such file or directory: 'c.yaml'
    warnings.warn(

tests/test_yaml_loader.py::test_multiple_filenames
  /nix/var/nix/builds/nix-build-python3.13-dynaconf-3.2.11.drv-0/source/dynaconf/loaders/base.py:104: UserWarning: yaml_loader: d.yml :[Errno 2] No such file or directory: 'd.yml'
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_base.py::test_envless_load_file - AssertionError: assert 42.1 == 'From development env'
================= 1 failed, 404 passed, 121 warnings in 8.10s ==================</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.26s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.30s call     tests/unit/test_unit.py::test_for_params
0.28s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.18s call     tests/test_fixtures.py::test_ansible_adhoc
0.08s call     tests/test_fixtures.py::test_ansible_module
0.07s call     tests/test_fixtures.py::test_localhost
0.04s call     tests/test_host_manager.py::test_host_manager_len[True]
0.03s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.03s call     tests/test_params.py::test_plugin_help
0.03s call     tests/test_params.py::test_report_header
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 1.72s ============</pre>
