From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Tue, 27 Jan 2026 22:44:17 +0000
Message-ID: <484546.c3807892296@nixpkgs.nixlore.dev>
In-Reply-To: <484546@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#issuecomment-3807892296
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484546`
Commit: [`468f65bc2f6e45272ba6c05108ecc3aeea882cd3`](https://github.com/NixOS/nixpkgs/commit/468f65bc2f6e45272ba6c05108ecc3aeea882cd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/468f65bc2f6e45272ba6c05108ecc3aeea882cd3..pull/484546/head))
Merge: [`4c632aaac01693d422f5fb406320521977c14773`](https://github.com/NixOS/nixpkgs/commit/4c632aaac01693d422f5fb406320521977c14773)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/21416424137

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

  :white_check_mark: 2 packages built:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.python-otcextensions
- python313Packages.python-otcextensions.dist
- python314Packages.python-otcextensions
- python314Packages.python-otcextensions.dist

---

Error logs: `aarch64-linux`

python313Packages.python-otcextensions
<pre>

======
Totals
======
Ran: 2327 tests in 16.1362 sec.
 - Passed: 2326
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 53.7094 sec.

==============
Worker Balance
==============
 - Worker 0 (582 tests) =&gt; 0:00:14.614026
 - Worker 1 (582 tests) =&gt; 0:00:13.713733
 - Worker 2 (582 tests) =&gt; 0:00:13.542836
 - Worker 3 (581 tests) =&gt; 0:00:14.499674</pre>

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
Ran: 2327 tests in 23.0979 sec.
 - Passed: 2320
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 7
Sum of execute time for each test: 62.6976 sec.

==============
Worker Balance
==============
 - Worker 0 (776 tests) =&gt; 0:00:23.097919
 - Worker 1 (776 tests) =&gt; 0:00:21.646183
 - Worker 2 (775 tests) =&gt; 0:00:19.465029</pre>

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
Ran: 2327 tests in 19.5521 sec.
 - Passed: 2320
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 7
Sum of execute time for each test: 54.8945 sec.

==============
Worker Balance
==============
 - Worker 0 (776 tests) =&gt; 0:00:19.058518
 - Worker 1 (776 tests) =&gt; 0:00:19.072315
 - Worker 2 (775 tests) =&gt; 0:00:18.662344</pre>
