From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzsz: fix build with gcc15
Date: Wed, 31 Dec 2025 01:30:05 +0000
Message-ID: <475445.c3701055602@nixpkgs.nixlore.dev>
In-Reply-To: <475445@nixpkgs.nixlore.dev>
References: <475445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475445#issuecomment-3701055602
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475445`
Commit: `49467cd1c012060ab1ed238d1e5d03446f752a72`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.labgrid
- python314Packages.labgrid.dist

  :white_check_mark: 14 packages built:

- akkuPackages.xyz-modem
- lrzsz
- minicom
- moserial
- nemu
- picocom
- python313Packages.labgrid
- python313Packages.labgrid.dist
- python313Packages.xmodem
- python313Packages.xmodem.dist
- python314Packages.xmodem
- python314Packages.xmodem.dist
- snagboot
- snagboot.dist

---

Error logs: `x86_64-linux`

python314Packages.labgrid
<pre>E           AssertionError: assert b&#x27;--lg-coordinator=COORDINATOR_ADDRESS&#x27; in b&#x27;\x1b[1;34musage: \x1b[0m\x1b[35m\x1b[1;35mpytest\x1b[0m\x1b[35m [options] [file_or_dir] [file_or_dir] [...]\x1b[0m\r...ied file_or_dir or current dir if not specified; fixtures with leading \&#x27;_\&#x27; are only shown with the \&#x27;-v\&#x27; option\r\n&#x27;
E            +  where b&#x27;\x1b[1;34musage: \x1b[0m\x1b[35m\x1b[1;35mpytest\x1b[0m\x1b[35m [options] [file_or_dir] [file_or_dir] [...]\x1b[0m\r...ied file_or_dir or current dir if not specified; fixtures with leading \&#x27;_\&#x27; are only shown with the \&#x27;-v\&#x27; option\r\n&#x27; = &lt;pexpect.pty_spawn.spawn object at 0x7ffff1ff3750&gt;.before

tests/test_fixtures.py:75: AssertionError
----------------------------- Captured stderr call -----------------------------
I0000 00:00:1767139634.791406     876 fork_posix.cc:71] Other threads are currently calling into gRPC, skipping fork() handlers
=============================== warnings summary ===============================
tests/test_client.py: 155 warnings
tests/test_coordinator.py: 15 warnings
tests/test_fixtures.py: 9 warnings
tests/test_flags.py: 6 warnings
tests/test_remote.py: 5 warnings
tests/test_steplogger.py: 1 warning
  /nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/pty.py:66: DeprecationWarning: This process (pid=876) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fixtures.py::test_help - AssertionError: assert b&#x27;--lg-coordinator=COORDINATOR_ADDRESS&#x27; in b&#x27;\x1b[1;...
= 1 failed, 321 passed, 51 skipped, 4 deselected, 191 warnings in 188.63s (0:03:08) =</pre>
