From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] python3Packages.ansible: 11.4.0 -> 11.8.0
Date: Thu, 07 Aug 2025 12:28:39 +0000
Message-ID: <431635.c3163979891@nixpkgs.nixlore.dev>
In-Reply-To: <431635@nixpkgs.nixlore.dev>
References: <431635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431635#issuecomment-3163979891
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-ansible already fails on Darwin (https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/python312Packages.pytest-ansible.x86_64-darwin, https://hydra.nixos.org/job/nixpkgs/nixpkgs-25.05-darwin/python312Packages.pytest-ansible.aarch64-darwin)

## `nixpkgs-review` result for [#431635](https://github.com/NixOS/nixpkgs/pull/431635)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431635 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16792272797

---
### `x86_64-linux`

  :white_check_mark: 46 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---
### `aarch64-linux`

  :white_check_mark: 46 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 42 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---

Error logs: `x86_64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.91s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
1.65s call     tests/test_fixtures.py::test_ansible_adhoc
1.55s call     tests/unit/test_unit.py::test_for_params
1.10s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.83s call     tests/test_fixtures.py::test_ansible_module
0.54s call     tests/test_host_manager.py::test_host_manager_len[True]
0.35s call     tests/test_fixtures.py::test_localhost
0.31s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.29s call     tests/test_params.py::test_plugin_help
0.26s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.23s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
=========== 1 failed, 196 passed, 2 skipped, 3 deselected in 12.39s ============</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.51s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.70s call     tests/unit/test_unit.py::test_for_params
0.56s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.22s call     tests/test_fixtures.py::test_ansible_adhoc
0.14s call     tests/test_fixtures.py::test_localhost
0.14s call     tests/test_fixtures.py::test_ansible_module
0.10s call     tests/test_host_manager.py::test_host_manager_len[True]
0.06s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.06s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.06s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.05s call     tests/test_params.py::test_report_header
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 3.47s ============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 42 packages built:

- ansible (ansible_2_18, python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist, python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-core
- python313Packages.ansible-core.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.ansible.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---

Error logs: `aarch64-darwin`

python312Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.36s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
1.15s call     tests/test_fixtures.py::test_ansible_module
0.47s call     tests/unit/test_unit.py::test_for_params
0.43s call     tests/test_fixtures.py::test_ansible_adhoc
0.40s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.22s call     tests/test_fixtures.py::test_localhost
0.19s call     tests/test_host_manager.py::test_host_manager_len[True]
0.08s call     tests/test_params.py::test_plugin_help
0.06s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.05s call     tests/test_params.py::test_report_header
0.04s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 5.48s ============</pre>

python313Packages.pytest-ansible
<pre>=========================== short test summary info ============================
ERROR test_params_required_when_using_fixture.py::test_func - pytest_ansible....
========================= 2 warnings, 1 error in 0.25s =========================
------------------------------ Captured log call -------------------------------
ERROR    pytest_ansible.units:units.py:49 No galaxy.yml file found, plugin not activated
============================= slowest 10 durations =============================
0.31s call     tests/unit/test_unit.py::test_for_params
0.27s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
0.18s call     tests/test_fixtures.py::test_ansible_adhoc
0.13s call     tests/test_fixtures.py::test_ansible_module
0.10s call     tests/test_fixtures.py::test_localhost
0.06s call     tests/test_host_manager.py::test_host_manager_len[True]
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
0.03s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
0.03s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.03s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
============ 1 failed, 196 passed, 2 skipped, 3 deselected in 2.03s ============</pre>
