From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-openstackclient: 8.2.0 -> 8.3.0
Date: Wed, 28 Jan 2026 20:06:41 +0000
Message-ID: <484233.c3813638286@nixpkgs.nixlore.dev>
In-Reply-To: <484233@nixpkgs.nixlore.dev>
References: <484233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484233#issuecomment-3813638286
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484233`
Commit: [`b2dcd52c7235207e7d8bfeb7053f85667c4c479a`](https://github.com/NixOS/nixpkgs/commit/b2dcd52c7235207e7d8bfeb7053f85667c4c479a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2dcd52c7235207e7d8bfeb7053f85667c4c479a..pull/484233/head))
Merge: [`27727c2533d7c7ee2f195dd026baf1059136f01c`](https://github.com/NixOS/nixpkgs/commit/27727c2533d7c7ee2f195dd026baf1059136f01c)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/21452832769

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 14 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

---

Error logs: `x86_64-linux`

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2759 tests in 28.3521 sec.
 - Passed: 2757
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 98.1761 sec.

==============
Worker Balance
==============
 - Worker 0 (799 tests) =&gt; 0:00:27.159080
 - Worker 1 (653 tests) =&gt; 0:00:23.833209
 - Worker 2 (679 tests) =&gt; 0:00:22.842718
 - Worker 3 (628 tests) =&gt; 0:00:27.457450</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 14 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

---

Error logs: `aarch64-linux`

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2759 tests in 15.9796 sec.
 - Passed: 2757
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 50.6006 sec.

==============
Worker Balance
==============
 - Worker 0 (799 tests) =&gt; 0:00:13.680922
 - Worker 1 (653 tests) =&gt; 0:00:12.344593
 - Worker 2 (679 tests) =&gt; 0:00:13.821932
 - Worker 3 (628 tests) =&gt; 0:00:13.294589</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 14 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

---

Error logs: `x86_64-darwin`

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2759 tests in 34.0992 sec.
 - Passed: 2757
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 96.9178 sec.

==============
Worker Balance
==============
 - Worker 0 (988 tests) =&gt; 0:00:33.762973
 - Worker 1 (903 tests) =&gt; 0:00:32.285940
 - Worker 2 (868 tests) =&gt; 0:00:34.099221</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python314Packages.python-heatclient
- python314Packages.python-heatclient.dist
- python314Packages.python-magnumclient
- python314Packages.python-magnumclient.dist
- python314Packages.python-neutronclient
- python314Packages.python-neutronclient.dist
- python314Packages.python-octaviaclient
- python314Packages.python-octaviaclient.dist
- python314Packages.python-openstackclient
- python314Packages.python-openstackclient.dist
- python314Packages.python-troveclient
- python314Packages.python-troveclient.dist

  :white_check_mark: 14 packages built:

- heatclient (python313Packages.python-heatclient)
- heatclient.dist (python313Packages.python-heatclient.dist)
- magnumclient (python313Packages.python-magnumclient)
- magnumclient.dist (python313Packages.python-magnumclient.dist)
- neutronclient (python313Packages.python-neutronclient)
- neutronclient.dist (python313Packages.python-neutronclient.dist)
- openstackclient (python313Packages.python-openstackclient)
- openstackclient-full
- openstackclient-full.dist
- openstackclient.dist (python313Packages.python-openstackclient.dist)
- python313Packages.python-octaviaclient
- python313Packages.python-octaviaclient.dist
- troveclient (python313Packages.python-troveclient)
- troveclient.dist (python313Packages.python-troveclient.dist)

---

Error logs: `aarch64-darwin`

python314Packages.python-openstackclient
<pre>

======
Totals
======
Ran: 2759 tests in 13.5616 sec.
 - Passed: 2757
 - Skipped: 0
 - Expected Fail: 0
 - Unexpected Success: 0
 - Failed: 2
Sum of execute time for each test: 36.8762 sec.

==============
Worker Balance
==============
 - Worker 0 (988 tests) =&gt; 0:00:13.096872
 - Worker 1 (903 tests) =&gt; 0:00:12.135895
 - Worker 2 (868 tests) =&gt; 0:00:13.435759</pre>
