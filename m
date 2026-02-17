From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiotools: init at 2.2.3
Date: Tue, 17 Feb 2026 22:33:29 +0000
Message-ID: <490797.c3917422312@nixpkgs.nixlore.dev>
In-Reply-To: <490797@nixpkgs.nixlore.dev>
References: <490797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490797#issuecomment-3917422312
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490797`
Commit: [`e25df4a6ff10186c832682d0ce3678455db0562d`](https://github.com/NixOS/nixpkgs/commit/e25df4a6ff10186c832682d0ce3678455db0562d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e25df4a6ff10186c832682d0ce3678455db0562d..pull/490797/head))
Merge: [`2f3ffb37dca4b7ebbddd507fec83cc4b8548c83e`](https://github.com/NixOS/nixpkgs/commit/2f3ffb37dca4b7ebbddd507fec83cc4b8548c83e)

Logs: https://github.com/robertjakub/nixpkgs-review-gha/actions/runs/22118146388

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aiotools
- python313Packages.aiotools.dist
- python314Packages.aiotools
- python314Packages.aiotools.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.aiotools
- python313Packages.aiotools.dist
- python314Packages.aiotools
- python314Packages.aiotools.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.aiotools
- python313Packages.aiotools.dist

  :white_check_mark: 2 packages built:

- python314Packages.aiotools
- python314Packages.aiotools.dist

---

Error logs: `x86_64-darwin`

python313Packages.aiotools
<pre>tests/test_ptaskgroup.py::test_ptaskgroup_current
tests/test_ptaskgroup.py::test_ptaskgroup_current
tests/test_ptaskgroup.py::test_ptaskgroup_current
  /nix/build/nix-6196-1989224250/source/tests/test_ptaskgroup.py:481: DeprecationWarning: Use aiotools.TaskScope instead.
    async with aiotools.PersistentTaskGroup(name=&quot;inner&quot;) as tg:

tests/test_ptaskgroup.py::test_ptaskgroup_enumeration
  /nix/build/nix-6196-1989224250/source/tests/test_ptaskgroup.py:507: DeprecationWarning: Use aiotools.TaskScope instead.
    async with aiotools.PersistentTaskGroup() as tg:

tests/test_ptaskgroup.py::test_ptaskgroup_enumeration
tests/test_ptaskgroup.py::test_ptaskgroup_enumeration
tests/test_ptaskgroup.py::test_ptaskgroup_enumeration
  /nix/build/nix-6196-1989224250/source/tests/test_ptaskgroup.py:501: DeprecationWarning: Use aiotools.TaskScope instead.
    async with aiotools.PersistentTaskGroup() as tg:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fork.py::test_fork_many[spawn-posix] - assert 100 == 101
= 1 failed, 169 passed, 20 skipped, 1 xfailed, 26 warnings in 118.44s (0:01:58) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.aiotools
- python313Packages.aiotools.dist
- python314Packages.aiotools
- python314Packages.aiotools.dist
