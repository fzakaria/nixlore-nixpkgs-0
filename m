From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shellescape: migrate to pyproject
Date: Thu, 02 Jul 2026 07:33:37 +0000
Message-ID: <537708.c4863303581@nixpkgs.nixlore.dev>
In-Reply-To: <537708@nixpkgs.nixlore.dev>
References: <537708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537708#issuecomment-4863303581
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 537708`
Commit: [`7b367a6396a3457e82c3918ff62e40999eb352f8`](https://github.com/NixOS/nixpkgs/commit/7b367a6396a3457e82c3918ff62e40999eb352f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b367a6396a3457e82c3918ff62e40999eb352f8..pull/537708/head))
Merge: [`a3e17b82dc905953946e2677f399dbafb2b031fd`](https://github.com/NixOS/nixpkgs/commit/a3e17b82dc905953946e2677f399dbafb2b031fd)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/28572679820

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cwltool
- cwltool.dist
- python313Packages.shellescape
- python313Packages.shellescape.dist
- python314Packages.shellescape
- python314Packages.shellescape.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- cwltool
- cwltool.dist
- python313Packages.shellescape
- python313Packages.shellescape.dist
- python314Packages.shellescape
- python314Packages.shellescape.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

  :white_check_mark: 4 packages built:

- python313Packages.shellescape
- python313Packages.shellescape.dist
- python314Packages.shellescape
- python314Packages.shellescape.dist

---

Error logs: `x86_64-darwin`

cwltool
<pre>SKIPPED [1] tests/test_js_sandbox.py:74: Requires the podman executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:94: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:125: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:180: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:238: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:297: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:390: Requires the singularity executable on the system path.
SKIPPED [9] tests/test_override.py:76: Requires the docker executable on the system path.
SKIPPED [4] tests/test_override.py:119: Requires the docker executable on the system path.
SKIPPED [2] tests/test_pack.py:187: Requires the docker executable on the system path.
SKIPPED [1] tests/test_parallel.py:11: Requires the docker executable on the system path.
SKIPPED [1] tests/test_parallel.py:24: Requires the docker executable on the system path.
SKIPPED [1] tests/test_path_checks.py:42: Requires the docker executable on the system path.
SKIPPED [7] tests/test_path_checks.py:64: Requires the docker executable on the system path.
SKIPPED [7] tests/test_path_checks.py:88: Requires the docker executable on the system path.
SKIPPED [11] tests/test_toolargparse.py:207: Requires the docker executable on the system path.
SKIPPED [1] tests/test_misc_cli.py:49: Requires the docker executable on the system path.
FAILED tests/test_caching.py::test_cache_default_literal_file[--parallel] - assert &#x27;completed success&#x27; in &quot;\x1b[1;30mINFO\x1b[0m -c 3.1.20260315121657\...
FAILED tests/test_caching.py::test_cache_default_literal_file[--parallel --debug] - assert &#x27;completed success&#x27; in &#x27;\x1b[1;30mINFO\x1b[0m -c 3.1.20260315121657\...
=========== 2 failed, 257 passed, 144 skipped, 14 warnings in 56.65s ===========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- cwltool
- cwltool.dist
- python313Packages.shellescape
- python313Packages.shellescape.dist
- python314Packages.shellescape
- python314Packages.shellescape.dist
