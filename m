From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.18.7 -> 2.19.0
Date: Sat, 26 Jul 2025 19:25:22 +0000
Message-ID: <428656.c3122680936@nixpkgs.nixlore.dev>
In-Reply-To: <428656@nixpkgs.nixlore.dev>
References: <428656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428656#issuecomment-3122680936
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428656`
Commit: `23f9ff2436e16261c7e73aa430f8ec0984d721e0`

---
### `x86_64-linux`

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

  :white_check_mark: 30 packages built:

- ansible (ansible_2_18, python313Packages.ansible-core)
- ansible-doctor
- ansible-doctor.dist
- ansible-later
- ansible-later.dist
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
  /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=308) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test___main__.py: 2 warnings
test/integration/test_config.py: 3 warnings
test/integration/test_display_callback.py: 16 warnings
  /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/pty.py:95: DeprecationWarning: This process (pid=305) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test_main.py::test_role_start
test/integration/test_main.py::test_playbook_start
  /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/multiprocessing/popen_fork.py:66: DeprecationWarning: This process (pid=308) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_display_callback.py::test_output_when_given_invalid_playbook - AssertionError: assert 'ERROR! the playbook:' in '\x1b[0;31m[ERROR]: the pl...
FAILED test/integration/test_events.py::test_include_role_events - AssertionError: assert None == 'ansible.builtin.debug'
===== 2 failed, 2033 passed, 56 skipped, 262 warnings in 126.75s (0:02:06) =====</pre>

python312Packages.pytest-ansible
<pre>FAILED tests/test_adhoc_result.py::test_getattr[True-yet_another_extra-hosts] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-another_host] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-localhost] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-yet_another_host] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-extra-hosts] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-extra-hosts_extra] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-yet_another_extra-hosts] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-none] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-all] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-glob] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-glob2] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-none] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-all] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-glob] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-glob2] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_fixtures.py::test_ansible_facts - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
FAILED tests/test_func.py::test_func - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
FAILED tests/test_params.py::test_param_override_with_marker - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
=========== 72 failed, 196 passed, 2 skipped, 2 deselected in 24.38s ===========</pre>

python313Packages.ansible-runner
<pre>  AttributeError: 'Base64IO' object has no attribute '_Base64IO__write_buffer'

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

test/integration/test___main__.py: 2 warnings
test/integration/test_config.py: 3 warnings
test/integration/test_display_callback.py: 16 warnings
  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=305) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test_main.py::test_role_start
test/integration/test_main.py::test_playbook_start
  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=311) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_display_callback.py::test_output_when_given_invalid_playbook - AssertionError: assert 'ERROR! the playbook:' in '\x1b[0;31m[ERROR]: the pl...
FAILED test/integration/test_events.py::test_include_role_events - AssertionError: assert None == 'ansible.builtin.debug'
===== 2 failed, 2033 passed, 56 skipped, 263 warnings in 124.22s (0:02:04) =====</pre>

python313Packages.pytest-ansible
<pre>FAILED tests/test_adhoc_result.py::test_getattr[True-yet_another_extra-hosts] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-another_host] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-localhost] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-yet_another_host] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-extra-hosts] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-extra-hosts_extra] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_getattr[False-yet_another_extra-hosts] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-none] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-all] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-glob] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[True-glob2] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-none] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-all] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-glob] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_adhoc_result.py::test_not_getattr[False-glob2] - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_fixtures.py::test_ansible_facts - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
FAILED tests/test_func.py::test_func - TypeError: TaskQueueManager.__init__() got an unexpected keyword argument '...
FAILED tests/test_params.py::test_params_required_when_using_fixture[ansible_facts] - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
FAILED tests/test_params.py::test_param_override_with_marker - assert <ExitCode.TESTS_FAILED: 1> == <ExitCode.OK: 0>
=========== 72 failed, 196 passed, 2 skipped, 2 deselected in 25.56s ===========</pre>
