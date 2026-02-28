From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tempest: 46.0.0 -> 46.1.1
Date: Sat, 28 Feb 2026 22:59:20 +0000
Message-ID: <495317.c3978369887@nixpkgs.nixlore.dev>
In-Reply-To: <495317@nixpkgs.nixlore.dev>
References: <495317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495317#issuecomment-3978369887
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495317`
Commit: [`0aab4e936527bad8640884bd803e6018b09af507`](https://github.com/NixOS/nixpkgs/commit/0aab4e936527bad8640884bd803e6018b09af507) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0aab4e936527bad8640884bd803e6018b09af507..pull/495317/head))
Merge: [`27512421d577a433acdfab4a1041efda46d4d94b`](https://github.com/NixOS/nixpkgs/commit/27512421d577a433acdfab4a1041efda46d4d94b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22530708422

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 16 packages built:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---

Error logs: `x86_64-linux`

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.8994 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 3.9831 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.765780
 - Worker 1 (100 tests) =&gt; 0:00:00.861490
 - Worker 2 (99 tests) =&gt; 0:00:01.605934
 - Worker 3 (99 tests) =&gt; 0:00:00.905973</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 16 packages built:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---

Error logs: `aarch64-linux`

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.6590 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 2.2960 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.363023
 - Worker 1 (100 tests) =&gt; 0:00:00.312645
 - Worker 2 (99 tests) =&gt; 0:00:01.341105
 - Worker 3 (99 tests) =&gt; 0:00:00.355389</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 4 packages built:

- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.tempest
- python314Packages.tempest.dist
