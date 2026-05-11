From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.otter-grader: init at 6.1.6; python3Packages.fica: init at 0.4.1
Date: Mon, 11 May 2026 05:41:24 +0000
Message-ID: <512278.c4417870497@nixpkgs.nixlore.dev>
In-Reply-To: <512278@nixpkgs.nixlore.dev>
References: <512278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512278#issuecomment-4417870497
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512278`
Commit: [`2bcdcf5e9588e289082ca107d702824ac4c957e7`](https://github.com/NixOS/nixpkgs/commit/2bcdcf5e9588e289082ca107d702824ac4c957e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bcdcf5e9588e289082ca107d702824ac4c957e7..pull/512278/head))
Merge: [`c00fe8271bc32351ce4d26e07d72f50c15be378a`](https://github.com/NixOS/nixpkgs/commit/c00fe8271bc32351ce4d26e07d72f50c15be378a)

Logs: https://github.com/HHR2020/nixpkgs-review-gha/actions/runs/25652164769

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.otter-grader
- python314Packages.otter-grader.dist

  :white_check_mark: 6 packages built:

- python313Packages.fica
- python313Packages.fica.dist
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python314Packages.fica
- python314Packages.fica.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.fica
- python313Packages.fica.dist
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python314Packages.fica
- python314Packages.fica.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist

  :white_check_mark: 4 packages built:

- python313Packages.fica
- python313Packages.fica.dist
- python314Packages.fica
- python314Packages.fica.dist

---

Error logs: `x86_64-darwin`

python313Packages.otter-grader
<pre>FAILED test/test_run/test_integration.py::test_force_public_test_summary - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_script - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_assignment_name - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_token_sanitization - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_pdf_via_html - PermissionError: [Errno 1] Operation not permitted
========== 17 failed, 114 passed, 8 deselected, 3 warnings in 36.73s ===========
R callback write-console: Warning messages:

R callback write-console: 1:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Library’ contains no packages

R callback write-console: 2:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Library’ contains no packages
  </pre>

python314Packages.otter-grader
<pre>FAILED test/test_run/test_integration.py::test_force_public_test_summary - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_script - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_assignment_name - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_token_sanitization - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_pdf_via_html - PermissionError: [Errno 1] Operation not permitted
========== 17 failed, 114 passed, 8 deselected, 3 warnings in 36.53s ===========
R callback write-console: Warning messages:

R callback write-console: 1:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Library’ contains no packages

R callback write-console: 2:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Library’ contains no packages
  </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist

  :white_check_mark: 4 packages built:

- python313Packages.fica
- python313Packages.fica.dist
- python314Packages.fica
- python314Packages.fica.dist

---

Error logs: `aarch64-darwin`

python313Packages.otter-grader
<pre>FAILED test/test_run/test_integration.py::test_force_public_test_summary - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_script - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_assignment_name - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_token_sanitization - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_pdf_via_html - PermissionError: [Errno 1] Operation not permitted
========== 17 failed, 114 passed, 8 deselected, 3 warnings in 22.75s ===========
R callback write-console: Warning messages:

R callback write-console: 1:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Library’ contains no packages

R callback write-console: 2:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Library’ contains no packages
  </pre>

python314Packages.otter-grader
<pre>FAILED test/test_run/test_integration.py::test_force_public_test_summary - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_script - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_assignment_name - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_token_sanitization - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_run/test_integration.py::test_pdf_via_html - PermissionError: [Errno 1] Operation not permitted
========== 17 failed, 114 passed, 8 deselected, 3 warnings in 23.21s ===========
R callback write-console: Warning messages:

R callback write-console: 1:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Library’ contains no packages

R callback write-console: 2:
R callback write-console: In (function (package, help, pos = 2, lib.loc = NULL, character.only = FALSE,  :
R callback write-console:

R callback write-console:  library ‘/nix/store/rcqgjj8hphkhqark1ibiwfaa7yrzniz3-apple-sdk-14.4/Library’ contains no packages
  </pre>
