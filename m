From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.macholib: 1.16.3 -> 1.16.4
Date: Sun, 18 Jan 2026 02:15:48 +0000
Message-ID: <465091.c3764705760@nixpkgs.nixlore.dev>
In-Reply-To: <465091@nixpkgs.nixlore.dev>
References: <465091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465091#issuecomment-3764705760
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465091`
Commit: `1eb266399ab8b7b722893bb685a82619743e247f`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- friture
- friture.dist
- pixelflasher
- pyfa
- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- friture
- friture.dist
- pixelflasher
- pyfa
- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python313Packages.macholib
- python313Packages.macholib.dist
- python313Packages.pyinstaller
- python313Packages.pyinstaller.dist
- python314Packages.macholib
- python314Packages.macholib.dist
- python314Packages.pyinstaller
- python314Packages.pyinstaller.dist

---

Error logs: `x86_64-darwin`

python313Packages.macholib
<pre>Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: unittestCheckPhase
Executing unittestCheckPhase
unittest flags: &#x27;&#x27;
....xxx...F...............x........
======================================================================
FAIL: test_shared_main (macholib_tests.test_command_line.TestCmdLine.test_shared_main)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-4628-1621896803/source/macholib_tests/test_command_line.py&quot;, line 94, in test_shared_main
    self.assertEqual(_cmdline.main(record_names), 0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 1 != 0

----------------------------------------------------------------------
Ran 35 tests in 0.007s

FAILED (failures=1, expected failures=4)</pre>

python314Packages.macholib
<pre>Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: unittestCheckPhase
Executing unittestCheckPhase
unittest flags: &#x27;&#x27;
....xxx...F...............x........
======================================================================
FAIL: test_shared_main (macholib_tests.test_command_line.TestCmdLine.test_shared_main)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-5365-3835567207/source/macholib_tests/test_command_line.py&quot;, line 94, in test_shared_main
    self.assertEqual(_cmdline.main(record_names), 0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 1 != 0

----------------------------------------------------------------------
Ran 35 tests in 0.006s

FAILED (failures=1, expected failures=4)</pre>

---

Error logs: `aarch64-darwin`

python313Packages.macholib
<pre>Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: unittestCheckPhase
Executing unittestCheckPhase
unittest flags: &#x27;&#x27;
....xxx...F...............x........
======================================================================
FAIL: test_shared_main (macholib_tests.test_command_line.TestCmdLine.test_shared_main)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-4562-1011866806/source/macholib_tests/test_command_line.py&quot;, line 94, in test_shared_main
    self.assertEqual(_cmdline.main(record_names), 0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 1 != 0

----------------------------------------------------------------------
Ran 35 tests in 0.005s

FAILED (failures=1, expected failures=4)</pre>

python314Packages.macholib
<pre>Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: unittestCheckPhase
Executing unittestCheckPhase
unittest flags: &#x27;&#x27;
....xxx...F...............x........
======================================================================
FAIL: test_shared_main (macholib_tests.test_command_line.TestCmdLine.test_shared_main)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/var/nix/builds/nix-4696-1586290121/source/macholib_tests/test_command_line.py&quot;, line 94, in test_shared_main
    self.assertEqual(_cmdline.main(record_names), 0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 1 != 0

----------------------------------------------------------------------
Ran 35 tests in 0.005s

FAILED (failures=1, expected failures=4)</pre>
