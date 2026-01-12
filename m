From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oslo-concurrency: 7.2.0 -> 7.3.0
Date: Mon, 12 Jan 2026 16:29:54 +0000
Message-ID: <479133.c3739428204@nixpkgs.nixlore.dev>
In-Reply-To: <479133@nixpkgs.nixlore.dev>
References: <479133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479133#issuecomment-3739428204
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479133`
Commit: [`b6f4fbf448c568f0dd5de0cdce44a814bdce3369`](https://github.com/NixOS/nixpkgs/commit/b6f4fbf448c568f0dd5de0cdce44a814bdce3369) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6f4fbf448c568f0dd5de0cdce44a814bdce3369..pull/479133/head))
Merge: [`17d4f7e61b0664a98632f9140e22d4d43d1c4fe4`](https://github.com/NixOS/nixpkgs/commit/17d4f7e61b0664a98632f9140e22d4d43d1c4fe4)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20925457634

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

  :white_check_mark: 20 packages built:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist

---

Error logs: `x86_64-linux`

python314Packages.oslo-concurrency
<pre>

======
Totals
======
Ran: 108 tests in 32.3056 sec.
 - Passed: 105
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 3
Sum of execute time for each test: 102.7244 sec.

==============
Worker Balance
==============
 - Worker 0 (27 tests) =&gt; 0:00:21.205961
 - Worker 1 (27 tests) =&gt; 0:00:22.642789
 - Worker 2 (27 tests) =&gt; 0:00:27.054675
 - Worker 3 (27 tests) =&gt; 0:00:32.213694</pre>

---
### `aarch64-linux`

  :x: 18 packages failed to build:

- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

  :white_check_mark: 20 packages built:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist

---

Error logs: `aarch64-linux`

python314Packages.oslo-concurrency
<pre>

======
Totals
======
Ran: 108 tests in 20.0140 sec.
 - Passed: 105
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 3
Sum of execute time for each test: 59.0546 sec.

==============
Worker Balance
==============
 - Worker 0 (27 tests) =&gt; 0:00:10.575704
 - Worker 1 (27 tests) =&gt; 0:00:13.061397
 - Worker 2 (27 tests) =&gt; 0:00:16.256328
 - Worker 3 (27 tests) =&gt; 0:00:19.438587</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 26 packages built:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python314Packages.python-aodhclient
- python314Packages.python-aodhclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 26 packages built:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.oslo-concurrency
- python313Packages.oslo-concurrency.dist
- python313Packages.osprofiler
- python313Packages.osprofiler.dist
- python313Packages.python-aodhclient
- python313Packages.python-aodhclient.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.oslo-concurrency
- python314Packages.oslo-concurrency.dist
- python314Packages.osprofiler
- python314Packages.osprofiler.dist
- python314Packages.tempest
- python314Packages.tempest.dist
