From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cx-logging: unbreak on darwin
Date: Mon, 20 Apr 2026 12:38:31 +0000
Message-ID: <511726.c4280787520@nixpkgs.nixlore.dev>
In-Reply-To: <511726@nixpkgs.nixlore.dev>
References: <511726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511726#issuecomment-4280787520
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511726`
Commit: [`b3eee1fcd268ef09a51217ff80c2262fedd1aece`](https://github.com/NixOS/nixpkgs/commit/b3eee1fcd268ef09a51217ff80c2262fedd1aece) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3eee1fcd268ef09a51217ff80c2262fedd1aece..pull/511726/head))
Merge: [`85fb7ee4781e18f4d73b5ea3cdcb0a37caca80cf`](https://github.com/NixOS/nixpkgs/commit/85fb7ee4781e18f4d73b5ea3cdcb0a37caca80cf)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24666445744

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- python313Packages.cx-freeze
- python313Packages.cx-freeze.dist
- python313Packages.cx-logging
- python313Packages.cx-logging.dist
- python313Packages.freeze-core
- python313Packages.freeze-core.dist
- python314Packages.cx-freeze
- python314Packages.cx-freeze.dist
- python314Packages.cx-logging
- python314Packages.cx-logging.dist
- python314Packages.freeze-core
- python314Packages.freeze-core.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cx-freeze
- python313Packages.cx-freeze.dist
- python314Packages.cx-freeze
- python314Packages.cx-freeze.dist

  :white_check_mark: 8 packages built:

- python313Packages.cx-logging
- python313Packages.cx-logging.dist
- python313Packages.freeze-core
- python313Packages.freeze-core.dist
- python314Packages.cx-logging
- python314Packages.cx-logging.dist
- python314Packages.freeze-core
- python314Packages.freeze-core.dist

---

Error logs: `aarch64-darwin`

python313Packages.cx-freeze
<pre>SKIPPED [1] tests/test_command_bdist_msi.py:52: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:65: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:76: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:88: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:99: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:110: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:121: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:132: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:167: Windows test
SKIPPED [1] tests/test_dep_parser.py:74: Linux test
SKIPPED [1] tests/test_dep_parser.py:102: Linux test
SKIPPED [1] tests/test_winversioninfo.py:36: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:55: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:99: Windows tests
SKIPPED [9] tests/test_winversioninfo.py:107: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:129: Windows tests
SKIPPED [3] tests/test_winversioninfo.py:135: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:162: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:167: Windows tests
========== 1 failed, 63 passed, 39 skipped, 272 deselected in 48.84s ===========</pre>

python314Packages.cx-freeze
<pre>SKIPPED [1] tests/test_command_bdist_msi.py:52: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:65: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:76: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:88: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:99: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:110: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:121: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:132: Windows test
SKIPPED [1] tests/test_command_bdist_msi.py:167: Windows test
SKIPPED [1] tests/test_dep_parser.py:74: Linux test
SKIPPED [1] tests/test_dep_parser.py:102: Linux test
SKIPPED [1] tests/test_winversioninfo.py:36: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:55: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:99: Windows tests
SKIPPED [9] tests/test_winversioninfo.py:107: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:129: Windows tests
SKIPPED [3] tests/test_winversioninfo.py:135: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:162: Windows tests
SKIPPED [1] tests/test_winversioninfo.py:167: Windows tests
========== 1 failed, 63 passed, 39 skipped, 272 deselected in 59.08s ===========</pre>
