From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.18.7 -> 2.19.1
Date: Tue, 26 Aug 2025 19:32:46 +0000
Message-ID: <435368.c3225477268@nixpkgs.nixlore.dev>
In-Reply-To: <435368@nixpkgs.nixlore.dev>
References: <435368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435368#issuecomment-3225477268
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435368`
Commit: `673da0e7855672d81645b9f025be222b225a7a9c`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ansible-later

  :x: 14 packages failed to build:

- ansible-navigator
- ansible-navigator.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.ansible-runner
- python313Packages.ansible-runner.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

  :white_check_mark: 28 packages built:

- ansible (ansible_2_18, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (ansible_2_18.dist, python313Packages.ansible-core.dist)
- molecule (python313Packages.molecule)
- molecule.dist (python313Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.dynaconf
- python312Packages.dynaconf.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.ansible-vault-rw
- python313Packages.ansible-vault-rw.dist
- python313Packages.dynaconf
- python313Packages.dynaconf.dist
- python313Packages.pytest-testinfra
- python313Packages.pytest-testinfra.dist

---

Error logs: `x86_64-linux`

python312Packages.ansible-runner
<pre>test/integration/test_transmit_worker_process.py: 9 warnings
  /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=309) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test___main__.py: 2 warnings
test/integration/test_config.py: 3 warnings
test/integration/test_display_callback.py: 16 warnings
  /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=303) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test_main.py::test_role_start
test/integration/test_main.py::test_playbook_start
  /nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=309) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_display_callback.py::test_output_when_given_invalid_playbook - AssertionError: assert 'ERROR! the playbook:' in '\x1b[0;31m[ERROR]: the pl...
FAILED test/integration/test_events.py::test_include_role_events - AssertionError: assert None == 'ansible.builtin.debug'
========== 2 failed, 2033 passed, 56 skipped, 262 warnings in 57.11s ===========</pre>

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

python313Packages.ansible-runner
<pre>test/integration/test_transmit_worker_process.py: 9 warnings
  /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=309) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test___main__.py: 2 warnings
test/integration/test_config.py: 3 warnings
test/integration/test_display_callback.py: 16 warnings
  /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=303) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test_main.py::test_role_start
test/integration/test_main.py::test_playbook_start
  /nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=309) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_display_callback.py::test_output_when_given_invalid_playbook - AssertionError: assert 'ERROR! the playbook:' in '\x1b[0;31m[ERROR]: the pl...
FAILED test/integration/test_events.py::test_include_role_events - AssertionError: assert None == 'ansible.builtin.debug'
========== 2 failed, 2033 passed, 56 skipped, 263 warnings in 53.81s ===========</pre>
