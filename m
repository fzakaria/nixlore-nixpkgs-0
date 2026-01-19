From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openstacksdk: 4.8.0 -> 4.9.0
Date: Mon, 19 Jan 2026 16:49:31 +0000
Message-ID: <481614.c3769334707@nixpkgs.nixlore.dev>
In-Reply-To: <481614@nixpkgs.nixlore.dev>
References: <481614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481614#issuecomment-3769334707
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481614 -p python3Packages.openstacksdk -p python3Packages.openstacksdk.tests`
Commit: [`92e6b463cf0a667394063ae2f5471207138beea6`](https://github.com/NixOS/nixpkgs/commit/92e6b463cf0a667394063ae2f5471207138beea6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/92e6b463cf0a667394063ae2f5471207138beea6..pull/481614/head))
Merge: [`920cdcb392ac42a4f1f61c85ba524b7aa59f2ac1`](https://github.com/NixOS/nixpkgs/commit/920cdcb392ac42a4f1f61c85ba524b7aa59f2ac1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21144471353

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python3Packages.openstacksdk
- python3Packages.openstacksdk.dist (python3Packages.openstacksdk.dist.dist, python3Packages.openstacksdk.dist.man)
- python3Packages.openstacksdk.man (python3Packages.openstacksdk.man.dist, python3Packages.openstacksdk.man.man)
- python3Packages.openstacksdk.tests.tests

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python3Packages.openstacksdk
- python3Packages.openstacksdk.dist (python3Packages.openstacksdk.dist.dist, python3Packages.openstacksdk.dist.man)
- python3Packages.openstacksdk.man (python3Packages.openstacksdk.man.dist, python3Packages.openstacksdk.man.man)
- python3Packages.openstacksdk.tests.tests

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- python3Packages.openstacksdk.tests.tests

  :white_check_mark: 3 packages built:

- python3Packages.openstacksdk
- python3Packages.openstacksdk.dist (python3Packages.openstacksdk.dist.dist, python3Packages.openstacksdk.dist.man)
- python3Packages.openstacksdk.man (python3Packages.openstacksdk.man.dist, python3Packages.openstacksdk.man.man)

---

Error logs: `x86_64-darwin`

python3Packages.openstacksdk.tests.tests
<pre>

======
Totals
======
Ran: 4501 tests in 433.0319 sec.
 - Passed: 4499
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 1247.9205 sec.

==============
Worker Balance
==============
 - Worker 0 (1501 tests) =&gt; 0:07:13.022990
 - Worker 1 (1500 tests) =&gt; 0:06:32.915622
 - Worker 2 (1500 tests) =&gt; 0:07:05.806098</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- python3Packages.openstacksdk.tests.tests

  :white_check_mark: 3 packages built:

- python3Packages.openstacksdk
- python3Packages.openstacksdk.dist (python3Packages.openstacksdk.dist.dist, python3Packages.openstacksdk.dist.man)
- python3Packages.openstacksdk.man (python3Packages.openstacksdk.man.dist, python3Packages.openstacksdk.man.man)

---

Error logs: `aarch64-darwin`

python3Packages.openstacksdk.tests.tests
<pre>

======
Totals
======
Ran: 4501 tests in 67.0211 sec.
 - Passed: 4499
 - Skipped: 1
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 1
Sum of execute time for each test: 189.7615 sec.

==============
Worker Balance
==============
 - Worker 0 (1501 tests) =&gt; 0:01:07.021068
 - Worker 1 (1500 tests) =&gt; 0:01:00.456602
 - Worker 2 (1500 tests) =&gt; 0:01:04.243539</pre>
