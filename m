From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Sun, 08 Mar 2026 18:28:33 +0000
Message-ID: <484546.c4019734015@nixpkgs.nixlore.dev>
In-Reply-To: <484546@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#issuecomment-4019734015
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484546`
Commit: [`5b5703fa3c8e38116277e89062320248dcbd2f13`](https://github.com/NixOS/nixpkgs/commit/5b5703fa3c8e38116277e89062320248dcbd2f13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b5703fa3c8e38116277e89062320248dcbd2f13..pull/484546/head))
Merge: [`1be5b0bac37542b04d750ba67a581ea63f138cc5`](https://github.com/NixOS/nixpkgs/commit/1be5b0bac37542b04d750ba67a581ea63f138cc5)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22826752938

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---

Error logs: `x86_64-darwin`

python313Packages.python-otcextensions
<pre>

======
Totals
======
Ran: 2321 tests in 33.9495 sec.
 - Passed: 2320
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 89.9588 sec.

==============
Worker Balance
==============
 - Worker 0 (774 tests) =&gt; 0:00:33.946499
 - Worker 1 (774 tests) =&gt; 0:00:31.154274
 - Worker 2 (773 tests) =&gt; 0:00:27.098748</pre>

python314Packages.python-otcextensions
<pre>

======
Totals
======
Ran: 2321 tests in 33.8049 sec.
 - Passed: 2320
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 86.5902 sec.

==============
Worker Balance
==============
 - Worker 0 (774 tests) =&gt; 0:00:33.593273
 - Worker 1 (774 tests) =&gt; 0:00:29.857400
 - Worker 2 (773 tests) =&gt; 0:00:25.179874</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---

Error logs: `aarch64-darwin`

python313Packages.python-otcextensions
<pre>

======
Totals
======
Ran: 2321 tests in 13.7363 sec.
 - Passed: 2320
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 35.5205 sec.

==============
Worker Balance
==============
 - Worker 0 (774 tests) =&gt; 0:00:13.653477
 - Worker 1 (774 tests) =&gt; 0:00:12.459354
 - Worker 2 (773 tests) =&gt; 0:00:10.805673</pre>

python314Packages.python-otcextensions
<pre>

======
Totals
======
Ran: 2321 tests in 11.4527 sec.
 - Passed: 2320
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 29.8036 sec.

==============
Worker Balance
==============
 - Worker 0 (774 tests) =&gt; 0:00:11.452734
 - Worker 1 (774 tests) =&gt; 0:00:10.190271
 - Worker 2 (773 tests) =&gt; 0:00:09.198701</pre>
