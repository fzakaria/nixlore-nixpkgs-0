From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.21.4 -> 2.21.5
Date: Wed, 14 Oct 2026 09:32:13 +0000
Message-ID: <573713.c6165297244@nixpkgs.nixlore.dev>
In-Reply-To: <573713@nixpkgs.nixlore.dev>
References: <573713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573713#issuecomment-6165297244
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573713`
Commit: `09e1ab21f27b6c3b4d4d31dfa3e585e340808772`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.ansible-kernel
- python313Packages.ansible-runner

  ✅ 27 packages built:

- ansible
- ansible-doctor
- ansible-lint
- bbot
- molecule
- pyinfra
- python313Packages.ansible-compat
- python313Packages.ansible-core
- ansible-navigator
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- tft-cli
- scap-security-guide

---

python313Packages.ansible-runner
<pre>test/integration/test_transmit_worker_process.py: 9 warnings
  /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=348) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test___main__.py: 2 warnings
test/integration/test_config.py: 3 warnings
test/integration/test_display_callback.py: 10 warnings
  /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=342) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

test/integration/test_main.py::test_role_start
test/integration/test_main.py::test_playbook_start
  /nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/multiprocessing/popen_fork.py:73: DeprecationWarning: This process (pid=348) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_transmit_worker_process.py::TestStreamingUsage::test_keepalive_setting[1] - assert 21 &lt; 15
FAILED test/integration/test_transmit_worker_process.py::TestStreamingUsage::test_keepalive_setting[None] - assert 22 &lt; 15
===== 2 failed, 2042 passed, 62 skipped, 270 warnings in 555.64s (0:09:15) =====</pre>
