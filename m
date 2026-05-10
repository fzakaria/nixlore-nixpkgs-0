From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labgrid: fix test_help under python 3.14
Date: Sun, 10 May 2026 14:29:28 +0000
Message-ID: <518712.c4415527510@nixpkgs.nixlore.dev>
In-Reply-To: <518712@nixpkgs.nixlore.dev>
References: <518712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518712#issuecomment-4415527510
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518712`
Commit: [`54eedc1c574b81fcbbf8b9c10a18fd00b5571f22`](https://github.com/NixOS/nixpkgs/commit/54eedc1c574b81fcbbf8b9c10a18fd00b5571f22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54eedc1c574b81fcbbf8b9c10a18fd00b5571f22..pull/518712/head))
Merge: [`fd6d75c79626b4abcb80ba294d1b27ed4a78035e`](https://github.com/NixOS/nixpkgs/commit/fd6d75c79626b4abcb80ba294d1b27ed4a78035e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25631066448

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.labgrid
- python313Packages.labgrid.dist

  :white_check_mark: 3 packages built:

- python314Packages.labgrid
- python314Packages.labgrid.dist
- tests.config-nix-unit

---

Error logs: `x86_64-linux`

python313Packages.labgrid
<pre>coordinator: INFO:root:set_resource Many NetworkSerialPort None
coordinator: INFO:root:set_resource Many NetworkService None
coordinator: INFO:root:client connected: ipv4:127.0.0.1:52490
--------------------------- Captured stderr teardown ---------------------------
I0510 14:26:13.442508     876 fork_posix.cc:71] Other threads are currently calling into gRPC, skipping fork() handlers
I0510 14:26:14.361038     876 fork_posix.cc:71] Other threads are currently calling into gRPC, skipping fork() handlers
=============================== warnings summary ===============================
tests/test_client.py: 155 warnings
tests/test_coordinator.py: 15 warnings
tests/test_fixtures.py: 9 warnings
tests/test_flags.py: 6 warnings
tests/test_remote.py: 5 warnings
tests/test_steplogger.py: 1 warning
  /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/pty.py:95: DeprecationWarning: This process (pid=876) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_client.py::test_remoteplace_target - ExceptionGroup: errors while tearing down &lt;Function test_remoteplace_target...
= 322 passed, 51 skipped, 4 deselected, 191 warnings, 1 error in 227.05s (0:03:47) =</pre>

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.labgrid
- python313Packages.labgrid.dist
- python314Packages.labgrid
- python314Packages.labgrid.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
