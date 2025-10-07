From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.9.3 -> 3.9.4
Date: Tue, 07 Oct 2025 10:28:11 +0000
Message-ID: <448545.c3376269263@nixpkgs.nixlore.dev>
In-Reply-To: <448545@nixpkgs.nixlore.dev>
References: <448545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448545#issuecomment-3376269263
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448545`
Commit: [`aa790dc6a2506165ca5c323cba0a7e8cfc39c274`](https://github.com/NixOS/nixpkgs/commit/aa790dc6a2506165ca5c323cba0a7e8cfc39c274) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa790dc6a2506165ca5c323cba0a7e8cfc39c274..pull/448545/head))
Merge: [`3627e2a266ce83fcd94b56430b6265e1f7067fcd`](https://github.com/NixOS/nixpkgs/commit/3627e2a266ce83fcd94b56430b6265e1f7067fcd)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18309355877

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)
- zkfuse
- zookeeper
- zookeeper_mt

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)
- zkfuse
- zookeeper
- zookeeper_mt

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)

  :white_check_mark: 2 packages built:

- zookeeper
- zookeeper_mt

---

Error logs: `x86_64-darwin`

perl538Packages.NetZooKeeper
<pre>t/50_access.t ..... 1/40
t/50_access.t ..... 2/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  4 wallclock secs ( 0.15 usr  0.08 sys +  1.90 cusr  0.42 csys =  2.55 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>

perlPackages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  3 wallclock secs ( 0.16 usr  0.09 sys +  1.90 cusr  0.45 csys =  2.60 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- perl538Packages.NetZooKeeper
- perl538Packages.NetZooKeeper.devdoc
- perlPackages.NetZooKeeper (perl540Packages.NetZooKeeper)
- perlPackages.NetZooKeeper.devdoc (perl540Packages.NetZooKeeper.devdoc)

  :white_check_mark: 2 packages built:

- zookeeper
- zookeeper_mt

---

Error logs: `aarch64-darwin`

perl538Packages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  0 wallclock secs ( 0.05 usr  0.02 sys +  0.50 cusr  0.14 csys =  0.71 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>

perlPackages.NetZooKeeper
<pre>t/50_access.t .....
t/50_access.t ..... 1/40

t/50_access.t ..... ok
t/60_watch.t ......
t/60_watch.t ...... 1/30

t/60_watch.t ...... ok

Test Summary Report
-------------------
t/10_invalid.t  (Wstat: 512 (exited 2) Tests: 89 Failed: 62)
  Failed tests:  7-8, 10-12, 15-28, 31-33, 36-41, 44-47
                50-56, 59-64, 67-70, 73-84, 87
  Non-zero exit status: 2
  Parse errors: Bad plan.  You planned 107 tests but ran 89.
Files=8, Tests=366,  0 wallclock secs ( 0.05 usr  0.02 sys +  0.51 cusr  0.14 csys =  0.72 CPU)
Result: FAIL
Failed 1/8 test programs. 62/366 subtests failed.
make: *** [Makefile:1053: test_dynamic] Error 255</pre>
