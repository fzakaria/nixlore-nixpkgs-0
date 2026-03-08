From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.20.0 -> 2.20.3
Date: Sun, 08 Mar 2026 20:22:04 +0000
Message-ID: <493762.c4019925194@nixpkgs.nixlore.dev>
In-Reply-To: <493762@nixpkgs.nixlore.dev>
References: <493762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493762#issuecomment-4019925194
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493762`
Commit: `8a453ec3b4549d6cd4cad7d614a3cfb8e97b2b69`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- bbot
- bbot.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist

  :white_check_mark: 44 packages built:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- nixpkgs-manual
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- scap-security-guide

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- bbot
- bbot.dist

  :white_check_mark: 48 packages built:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- nixpkgs-manual
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist
- scap-security-guide

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- bbot
- bbot.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist

  :white_check_mark: 43 packages built:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- nixpkgs-manual
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- bbot
- bbot.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist

  :white_check_mark: 43 packages built:

- ansible (python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (python313Packages.ansible-core.dist)
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- nixpkgs-manual
- pyinfra (python313Packages.pyinfra)
- pyinfra.dist (python313Packages.pyinfra.dist)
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
- python314Packages.ansible-compat
- python314Packages.ansible-compat.dist
- python314Packages.ansible-core
- python314Packages.ansible-core.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.ansible-runner
- python314Packages.ansible-runner.dist
- python314Packages.ansible-vault-rw
- python314Packages.ansible-vault-rw.dist
- python314Packages.dynaconf
- python314Packages.dynaconf.dist
- python314Packages.molecule
- python314Packages.molecule.dist
- python314Packages.pyinfra
- python314Packages.pyinfra.dist
- python314Packages.pytest-testinfra
- python314Packages.pytest-testinfra.dist

---

Error logs: `x86_64-linux`

bbot
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.7.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.7.2-py3-none-any.whl
Finished creating a wheel...
/build/bbot-2.7.2/dist /build/bbot-2.7.2
Unpacking to: unpacked/bbot-2.7.2...OK
Repacking wheel as ./bbot-2.7.2-py3-none-any.whl...OK
/build/bbot-2.7.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.7.2-py3-none-any.whl
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0</pre>

python313Packages.pytest-ansible
<pre>========================= 1 warning, 1 error in 0.13s ==========================
============================= slowest 10 durations =============================
3.23s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_facts]
3.21s call     tests/test_adhoc_result.py::test_not_getattr[True-glob2]
2.87s call     tests/test_adhoc_result.py::test_not_contains[True-all]
2.84s call     tests/test_adhoc_result.py::test_getitem[True-yet_another_extra-hosts]
2.79s call     tests/test_adhoc_result.py::test_not_getattr[True-none]
2.68s call     tests/test_adhoc_result.py::test_contains[True-yet_another_host]
2.56s call     tests/test_adhoc_result.py::test_getattr[True-extra-hosts_extra]
2.56s call     tests/test_adhoc_result.py::test_values[True]
2.54s call     tests/test_adhoc_result.py::test_getitem[True-yet_another_host]
2.52s call     tests/test_adhoc_result.py::test_not_contains[True-glob]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_module] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
================== 3 failed, 265 passed, 4 skipped in 24.15s ===================</pre>

python314Packages.pytest-ansible
<pre>========================= 1 warning, 1 error in 0.05s ==========================
============================= slowest 10 durations =============================
3.66s call     tests/test_adhoc_result.py::test_not_getitem[True-none]
3.57s call     tests/test_adhoc_result.py::test_getitem[True-extra-hosts_extra]
3.55s call     tests/test_adhoc_result.py::test_getattr[False-yet_another_host]
3.47s call     tests/test_adhoc_result.py::test_len[True]
3.46s call     tests/test_adhoc_result.py::test_not_getattr[True-none]
3.44s call     tests/test_adhoc_result.py::test_not_contains[True-none]
3.39s call     tests/test_adhoc_result.py::test_not_getitem[False-glob]
3.37s call     tests/test_adhoc_result.py::test_not_getitem[False-none]
3.29s call     tests/test_adhoc_result.py::test_not_getattr[True-glob]
3.23s call     tests/test_adhoc_result.py::test_contains[True-another_host]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_module_dispatcher.py::test_dispatcher_len[True-5] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
================== 3 failed, 265 passed, 4 skipped in 24.01s ===================</pre>

---

Error logs: `aarch64-linux`

bbot
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.7.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.7.2-py3-none-any.whl
Finished creating a wheel...
/build/bbot-2.7.2/dist /build/bbot-2.7.2
Unpacking to: unpacked/bbot-2.7.2...OK
Repacking wheel as ./bbot-2.7.2-py3-none-any.whl...OK
/build/bbot-2.7.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.7.2-py3-none-any.whl
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0</pre>

---

Error logs: `x86_64-darwin`

bbot
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.7.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.7.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-93165-3440313809/bbot-2.7.2/dist /nix/var/nix/builds/nix-93165-3440313809/bbot-2.7.2
Unpacking to: unpacked/bbot-2.7.2...OK
Repacking wheel as ./bbot-2.7.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-93165-3440313809/bbot-2.7.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.7.2-py3-none-any.whl
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0</pre>

python313Packages.pytest-ansible
<pre>0.09s call     tests/test_fixtures.py::test_ansible_module
0.05s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_module]
0.05s call     tests/test_params.py::test_params_required_when_using_fixture[ansible_adhoc]
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
================== 12 failed, 185 passed, 4 skipped in 3.96s ===================</pre>

python314Packages.pytest-ansible
<pre>0.14s call     tests/test_fixtures.py::test_ansible_module
0.07s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.07s call     tests/test_params.py::test_params_not_required_when_not_using_fixture
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
================== 12 failed, 185 passed, 4 skipped in 4.33s ===================</pre>

---

Error logs: `aarch64-darwin`

bbot
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.7.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.7.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-65261-910568375/bbot-2.7.2/dist /nix/var/nix/builds/nix-65261-910568375/bbot-2.7.2
Unpacking to: unpacked/bbot-2.7.2...OK
Repacking wheel as ./bbot-2.7.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-65261-910568375/bbot-2.7.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.7.2-py3-none-any.whl
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0</pre>

python313Packages.pytest-ansible
<pre>0.05s call     tests/test_fixtures.py::test_localhost
0.02s call     tests/test_params.py::test_params_required_without_inventory_with_host_pattern_v2
0.02s call     tests/test_params.py::test_deprecated_connection_warning_integration
=========================== short test summary info ============================
SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
================== 12 failed, 185 passed, 4 skipped in 2.32s ===================</pre>

python314Packages.pytest-ansible
<pre>        __builtins__ = &lt;builtins&gt;
        __cached__ = &#x27;/nix/store/gffyipai9rbb4q2jvrjgan3iv9599nq5-python3.14-ansible-core-2.20.3/lib/python3.14/site-packages/ansible/utils/__pycache__/vars.cpython-314.pyc&#x27;
        __doc__    = None
        __file__   = &#x27;/nix/store/gffyipai9rbb4q2jvrjgan3iv9599nq5-python3.14-ansible-core-2.20.3/lib/python3.14/site-packages/ansible/utils/vars.py&#x27;
        __loader__ = &lt;_frozen_importlib_external.SourceFileLoader object at 0x115f575f0&gt;
        __name__   = &#x27;ansible.utils.vars&#x27;
        __package__ = &#x27;ansible.utils&#x27;
        __spec__   = ModuleSpec(name=&#x27;ansible.utils.vars&#x27;, loader=&lt;_frozen_importlib_external.SourceFileLoader object at 0x115f575f0&gt;, orig...re/gffyipai9rbb4q2jvrjgan3iv9599nq5-python3.14-ansible-core-2.20.3/lib/python3.14/site-packages/ansible/utils/vars.py&#x27;)
        _json      = &lt;module &#x27;ansible._internal._json&#x27; from &#x27;/nix/store/gffyipai9rbb4q2jvrjgan3iv9599nq5-python3.14-ansible-core-2.20.3/lib/python3.14/site-packages/ansible/_internal/_json/__init__.py&#x27;&gt;
        annotations = _Feature((3, 7, 0, &#x27;beta&#x27;, 1), None, 16777216)
        context    = &lt;module &#x27;ansible.context&#x27; from &#x27;/nix/store/gffyipai9rbb4q2jvrjgan3iv9599nq5-python3.14-ansible-core-2.20.3/lib/python3.14/site-packages/ansible/context.py&#x27;&gt;
        dumps      = &lt;function dumps at 0x10566eb90&gt;
        keyword    = &lt;module &#x27;keyword&#x27; from &#x27;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/keyword.py&#x27;&gt;
        secrets    = &lt;module &#x27;secrets&#x27; from &#x27;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/secrets.py&#x27;&gt;
        t          = &lt;module &#x27;typing&#x27; from &#x27;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/typing.py&#x27;&gt;
        uuid       = &lt;module &#x27;uuid&#x27; from &#x27;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/uuid.py&#x27;&gt;
/nix/store/gffyipai9rbb4q2jvrjgan3iv9599nq5-python3.14-ansible-core-2.20.3/lib/python3.14/site-packages/ansible/_internal/_templating/_jinja_bits.py:54: in &lt;module&gt;
    from ._jinja_plugins import JinjaPluginIntercept, _query, _lookup, _now, _wrap_plugin_output, get_first_marker_arg, _DirectCall, _jinja_const_template_warning
        AnsibleAccessContext = &lt;class &#x27;ansible._internal._templating._access.AnsibleAccessContext&#x27;&gt;
    </pre>
