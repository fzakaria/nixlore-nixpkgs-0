From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openstacksdk: 4.8.0 -> 4.9.0
Date: Mon, 19 Jan 2026 14:39:14 +0000
Message-ID: <481614.c3768658316@nixpkgs.nixlore.dev>
In-Reply-To: <481614@nixpkgs.nixlore.dev>
References: <481614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481614#issuecomment-3768658316
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481614 -p python3Packages.openstacksdk.tests`
Commit: [`caec522459a604e3164c43e04c313b5d708ee70f`](https://github.com/NixOS/nixpkgs/commit/caec522459a604e3164c43e04c313b5d708ee70f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caec522459a604e3164c43e04c313b5d708ee70f..pull/481614/head))
Merge: [`c3c1931fa5d1e7e00fa3b63a0931d93fd945df4e`](https://github.com/NixOS/nixpkgs/commit/c3c1931fa5d1e7e00fa3b63a0931d93fd945df4e)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21140431581

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python3Packages.openstacksdk.tests.tests

---

Error logs: `x86_64-linux`

python3Packages.openstacksdk.tests.tests
<pre>

======
Totals
======
Ran: 4503 tests in 171.6362 sec.
 - Passed: 4501
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 644.7597 sec.

==============
Worker Balance
==============
 - Worker 0 (1126 tests) =&gt; 0:02:46.570034
 - Worker 1 (1126 tests) =&gt; 0:02:38.031417
 - Worker 2 (1126 tests) =&gt; 0:02:32.115625
 - Worker 3 (1125 tests) =&gt; 0:02:51.434791</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python3Packages.openstacksdk.tests.tests

---

Error logs: `aarch64-linux`

python3Packages.openstacksdk.tests.tests
<pre>

======
Totals
======
Ran: 4503 tests in 113.9305 sec.
 - Passed: 4501
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 429.4692 sec.

==============
Worker Balance
==============
 - Worker 0 (1126 tests) =&gt; 0:01:51.410006
 - Worker 1 (1126 tests) =&gt; 0:01:45.305113
 - Worker 2 (1126 tests) =&gt; 0:01:42.522372
 - Worker 3 (1125 tests) =&gt; 0:01:53.930458</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- python3Packages.openstacksdk.tests.tests

---

Error logs: `x86_64-darwin`

python3Packages.openstacksdk.tests.tests
<pre>

======
Totals
======
Ran: 4503 tests in 500.7674 sec.
 - Passed: 4498
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 4
Sum of execute time for each test: 1390.9079 sec.

==============
Worker Balance
==============
 - Worker 0 (1501 tests) =&gt; 0:06:59.388264
 - Worker 1 (1501 tests) =&gt; 0:08:20.280413
 - Worker 2 (1501 tests) =&gt; 0:07:55.659534</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- python3Packages.openstacksdk.tests.tests

---

Error logs: `aarch64-darwin`

python3Packages.openstacksdk.tests.tests
<pre>

======
Totals
======
Ran: 4503 tests in 71.9263 sec.
 - Passed: 4501
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 200.7559 sec.

==============
Worker Balance
==============
 - Worker 0 (1501 tests) =&gt; 0:01:03.250895
 - Worker 1 (1501 tests) =&gt; 0:01:11.802242
 - Worker 2 (1501 tests) =&gt; 0:01:08.013279</pre>
