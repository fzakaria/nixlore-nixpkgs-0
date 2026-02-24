From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oslo-log: 8.0.0 -> 8.1.0
Date: Tue, 24 Feb 2026 17:17:20 +0000
Message-ID: <493512.c3953571306@nixpkgs.nixlore.dev>
In-Reply-To: <493512@nixpkgs.nixlore.dev>
References: <493512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493512#issuecomment-3953571306
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493512`
Commit: [`fd891f7807400a2004203d3d640df62b2a3cf00b`](https://github.com/NixOS/nixpkgs/commit/fd891f7807400a2004203d3d640df62b2a3cf00b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd891f7807400a2004203d3d640df62b2a3cf00b..pull/493512/head))
Merge: [`147d6ad15fd1e9e540dad83814db4938ed3a3efa`](https://github.com/NixOS/nixpkgs/commit/147d6ad15fd1e9e540dad83814db4938ed3a3efa)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22361039017

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 44 packages built:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---

Error logs: `x86_64-linux`

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.9561 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 3.7932 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.734912
 - Worker 1 (100 tests) =&gt; 0:00:00.674239
 - Worker 2 (99 tests) =&gt; 0:00:01.720449
 - Worker 3 (99 tests) =&gt; 0:00:00.799491</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 44 packages built:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist
- python314Packages.tempest
- python314Packages.tempest.dist

---

Error logs: `aarch64-linux`

python314Packages.python-troveclient
<pre>

======
Totals
======
Ran: 398 tests in 1.2821 sec.
 - Passed: 396
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 2.1613 sec.

==============
Worker Balance
==============
 - Worker 0 (100 tests) =&gt; 0:00:00.351108
 - Worker 1 (100 tests) =&gt; 0:00:00.282423
 - Worker 2 (99 tests) =&gt; 0:00:01.273178
 - Worker 3 (99 tests) =&gt; 0:00:00.320173</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 34 packages failed to build:

- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- manilaclient (python313Packages.python-manilaclient)
- manilaclient.dist (python313Packages.python-manilaclient.dist)
- mistralclient (python313Packages.python-mistralclient)
- mistralclient.dist (python313Packages.python-mistralclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient-full
- openstackclient-full.dist
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)
- python313Packages.python-zaqarclient
- python313Packages.python-zaqarclient.dist
- zunclient (python313Packages.python-zunclient)
- zunclient.dist (python313Packages.python-zunclient.dist)
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-manilaclient
- python314Packages.python-manilaclient.dist
- python314Packages.python-mistralclient
- python314Packages.python-mistralclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist
- python314Packages.python-zaqarclient
- python314Packages.python-zaqarclient.dist
- python314Packages.python-zunclient
- python314Packages.python-zunclient.dist

  :white_check_mark: 12 packages built:

- python313Packages.oslo-log
- python313Packages.oslo-log.dist
- python313Packages.oslo-metrics
- python313Packages.oslo-metrics.dist
- python313Packages.tempest
- python313Packages.tempest.dist
- python314Packages.oslo-log
- python314Packages.oslo-log.dist
- python314Packages.oslo-metrics
- python314Packages.oslo-metrics.dist
- python314Packages.tempest
- python314Packages.tempest.dist
