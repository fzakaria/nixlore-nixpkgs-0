From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: add pytest to dependencies for cross-compilation
Date: Tue, 12 May 2026 23:18:13 +0000
Message-ID: <519550.c4435613064@nixpkgs.nixlore.dev>
In-Reply-To: <519550@nixpkgs.nixlore.dev>
References: <519550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519550#issuecomment-4435613064
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519550`
Commit: `808e223b1f9e0af3c9c9f229ff78e31c8c9bfaa2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.labgrid
- python314Packages.labgrid.dist

  :white_check_mark: 2 packages built:

- python313Packages.labgrid
- python313Packages.labgrid.dist

---

Error logs: `x86_64-linux`

python314Packages.labgrid
<pre>E           AssertionError: assert b&#x27;--lg-coordinator=COORDINATOR_ADDRESS&#x27; in b&#x27;\x1b[1;34musage: \x1b[0m\x1b[35m\x1b[1;35mpytest\x1b[0m\x1b[35m [options] [file_or_dir] [file_or_dir] [...]\x1b[0m\r...ied file_or_dir or current dir if not specified; fixtures with leading \&#x27;_\&#x27; are only shown with the \&#x27;-v\&#x27; option\r\n&#x27;
E            +  where b&#x27;\x1b[1;34musage: \x1b[0m\x1b[35m\x1b[1;35mpytest\x1b[0m\x1b[35m [options] [file_or_dir] [file_or_dir] [...]\x1b[0m\r...ied file_or_dir or current dir if not specified; fixtures with leading \&#x27;_\&#x27; are only shown with the \&#x27;-v\&#x27; option\r\n&#x27; = &lt;pexpect.pty_spawn.spawn object at 0x7ffff1c2b390&gt;.before

tests/test_fixtures.py:75: AssertionError
----------------------------- Captured stderr call -----------------------------
I0512 23:17:14.928374     881 fork_posix.cc:71] Other threads are currently calling into gRPC, skipping fork() handlers
=============================== warnings summary ===============================
tests/test_client.py: 155 warnings
tests/test_coordinator.py: 15 warnings
tests/test_fixtures.py: 9 warnings
tests/test_flags.py: 6 warnings
tests/test_remote.py: 5 warnings
tests/test_steplogger.py: 1 warning
  /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/pty.py:66: DeprecationWarning: This process (pid=881) is multi-threaded, use of forkpty() may lead to deadlocks in the child.
    pid, fd = os.forkpty()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fixtures.py::test_help - AssertionError: assert b&#x27;--lg-coordinator=COORDINATOR_ADDRESS&#x27; in b&#x27;\x1b[1;...
= 1 failed, 321 passed, 51 skipped, 4 deselected, 191 warnings in 178.45s (0:02:58) =</pre>
