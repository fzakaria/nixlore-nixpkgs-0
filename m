From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.20.0 -> 2.20.3
Date: Fri, 06 Mar 2026 14:55:24 +0000
Message-ID: <493762.r3904185863@nixpkgs.nixlore.dev>
In-Reply-To: <493762@nixpkgs.nixlore.dev>
References: <493762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493762#pullrequestreview-3904185863
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493762](https://github.com/NixOS/nixpkgs/pull/493762)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493762`
Commit: [`f43cd31432a9dffc844a30a80277a633018521d3`](https://github.com/NixOS/nixpkgs/commit/f43cd31432a9dffc844a30a80277a633018521d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f43cd31432a9dffc844a30a80277a633018521d3..pull/493762/head))
Merge: [`1c07de8b5f33b657f0ce435b7a6aa560d1713d99`](https://github.com/NixOS/nixpkgs/commit/1c07de8b5f33b657f0ce435b7a6aa560d1713d99)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22767429304

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- bbot
- bbot.dist

  :white_check_mark: 47 packages built:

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

Error logs: `x86_64-linux`

bbot
<pre>Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.8.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.8.2-py3-none-any.whl
Finished creating a wheel...
/build/bbot-2.8.2/dist /build/bbot-2.8.2
Unpacking to: unpacked/bbot-2.8.2...OK
Repacking wheel as ./bbot-2.8.2-py3-none-any.whl...OK
/build/bbot-2.8.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.8.2-py3-none-any.whl
  - cloudcheck&lt;10.0.0,&gt;=9.2.0 not satisfied by version 7.2.11
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0
  - yara-python==4.5.2 not satisfied by version 4.5.4</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- bbot
- bbot.dist

  :white_check_mark: 47 packages built:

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

Error logs: `aarch64-linux`

bbot
<pre>Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.8.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.8.2-py3-none-any.whl
Finished creating a wheel...
/build/bbot-2.8.2/dist /build/bbot-2.8.2
Unpacking to: unpacked/bbot-2.8.2...OK
Repacking wheel as ./bbot-2.8.2-py3-none-any.whl...OK
/build/bbot-2.8.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.8.2-py3-none-any.whl
  - cloudcheck&lt;10.0.0,&gt;=9.2.0 not satisfied by version 7.2.11
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0
  - yara-python==4.5.2 not satisfied by version 4.5.4</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- bbot
- bbot.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist

  :white_check_mark: 42 packages built:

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

Error logs: `x86_64-darwin`

bbot
<pre>Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.8.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.8.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-33165-1518399821/bbot-2.8.2/dist /nix/build/nix-33165-1518399821/bbot-2.8.2
Unpacking to: unpacked/bbot-2.8.2...OK
Repacking wheel as ./bbot-2.8.2-py3-none-any.whl...OK
/nix/build/nix-33165-1518399821/bbot-2.8.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.8.2-py3-none-any.whl
  - cloudcheck&lt;10.0.0,&gt;=9.2.0 not satisfied by version 7.2.11
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0
  - yara-python==4.5.2 not satisfied by version 4.5.4</pre>

python313Packages.pytest-ansible
<pre>SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-5] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-6] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-7] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-8] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
================== 16 failed, 181 passed, 4 skipped in 25.20s ==================</pre>

python314Packages.pytest-ansible
<pre>SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-5] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-6] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-7] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-8] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
================== 16 failed, 181 passed, 4 skipped in 20.75s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- bbot
- bbot.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist
- python314Packages.pytest-ansible
- python314Packages.pytest-ansible.dist

  :white_check_mark: 42 packages built:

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

Error logs: `aarch64-darwin`

bbot
<pre>Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.8.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.8.2-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3925-63113499/bbot-2.8.2/dist /nix/build/nix-3925-63113499/bbot-2.8.2
Unpacking to: unpacked/bbot-2.8.2...OK
Repacking wheel as ./bbot-2.8.2-py3-none-any.whl...OK
/nix/build/nix-3925-63113499/bbot-2.8.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.8.2-py3-none-any.whl
  - cloudcheck&lt;10.0.0,&gt;=9.2.0 not satisfied by version 7.2.11
  - websockets&lt;16.0.0,&gt;=14.0.0 not satisfied by version 16.0
  - yara-python==4.5.2 not satisfied by version 4.5.4</pre>

python313Packages.pytest-ansible
<pre>SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-5] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-6] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-7] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-8] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
================== 16 failed, 181 passed, 4 skipped in 11.39s ==================</pre>

python314Packages.pytest-ansible
<pre>SKIPPED [2] tests/test_module_result.py:94: condition: True
SKIPPED [1] tests/test_plugin.py:62: Functionality is unsupported on Ansible 2.19+
SKIPPED [1] tests/test_plugin.py:86: Functionality is unsupported on Ansible 2.19+
FAILED tests/test_fixtures.py::test_ansible_module - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_fixtures.py::test_localhost - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_len[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_len[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert &lt;ExitCode.TESTS_FAILED: 1&gt; == &lt;ExitCode.OK: 0&gt;
FAILED tests/test_host_manager.py::test_host_manager_keys[True] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_keys[False] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-0] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-1] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-2] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-3] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-4] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-5] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-6] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-7] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
FAILED tests/test_host_manager.py::test_host_manager_contains[True-8] - TypeError: Cannot define type &#x27;_AnsibleLazyTemplateDict&#x27; since &#x27;_AnsibleLaz...
================== 16 failed, 181 passed, 4 skipped in 7.07s ===================</pre>
