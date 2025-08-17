From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ansible-compat: 25.8.0 -> 25.8.1
Date: Sun, 17 Aug 2025 17:59:13 +0000
Message-ID: <434250.c3194555023@nixpkgs.nixlore.dev>
In-Reply-To: <434250@nixpkgs.nixlore.dev>
References: <434250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434250#issuecomment-3194555023
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434250`
Commit: `309f3f499f6eb76a01c52265fb30b2f87685da0e`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 12 packages built:

- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 12 packages built:

- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist

---

Error logs: `x86_64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 2.50s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
5.69s call     tests/unit/test_unit.py::test_for_params
2.86s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
2.14s call     tests/test_fixtures.py::test_ansible_adhoc
2.01s call     tests/test_fixtures.py::test_ansible_module
1.95s call     tests/test_fixtures.py::test_localhost
1.17s call     tests/test_host_manager.py::test_host_manager_len[True]
0.71s call     tests/test_params.py::test_param_requires_value[--module-path]
0.69s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.57s call     tests/test_params.py::test_param_requires_value[--become-user]
0.56s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
=========== 1 failed, 196 passed, 2 skipped, 3 deselected in 32.46s ============</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 2.98s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
5.98s call     tests/unit/test_unit.py::test_for_params
3.36s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
2.01s call     tests/test_fixtures.py::test_ansible_module
1.94s call     tests/test_fixtures.py::test_localhost
1.87s call     tests/test_fixtures.py::test_ansible_adhoc
1.27s call     tests/test_host_manager.py::test_host_manager_len[True]
0.79s call     tests/test_params.py::test_report_header
0.68s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.64s call     tests/test_params.py::test_plugin_markers
0.59s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
=========== 1 failed, 196 passed, 2 skipped, 3 deselected in 31.52s ============</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 1.67s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
1.73s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
1.22s call     tests/unit/test_unit.py::test_for_params
0.82s call     tests/test_fixtures.py::test_ansible_adhoc
0.66s call     tests/test_fixtures.py::test_localhost
0.65s call     tests/test_fixtures.py::test_ansible_module
0.39s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.33s call     tests/test_host_manager.py::test_host_manager_len[True]
0.21s call     tests/test_params.py::test_plugin_markers
0.16s call     tests/test_module_dispatcher.py::test_dispatcher_len[False-5]
0.15s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 9.66s ============</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 1.64s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
3.09s call     tests/unit/test_unit.py::test_for_params
1.78s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
1.04s call     tests/test_fixtures.py::test_ansible_adhoc
0.55s call     tests/test_fixtures.py::test_ansible_module
0.52s call     tests/test_fixtures.py::test_localhost
0.31s call     tests/test_host_manager.py::test_host_manager_len[True]
0.26s call     tests/test_params.py::test_plugin_markers
0.19s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.15s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.14s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
=========== 1 failed, 196 passed, 2 skipped, 3 deselected in 11.63s ============</pre>
