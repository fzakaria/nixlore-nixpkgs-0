From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 3.10.0 -> 3.11.1
Date: Thu, 09 Apr 2026 05:04:18 +0000
Message-ID: <508177.c4211569639@nixpkgs.nixlore.dev>
In-Reply-To: <508177@nixpkgs.nixlore.dev>
References: <508177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508177#issuecomment-4211569639
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508177`
Commit: [`e8fadeb6b6ac2b9b24684506993dd452d0750530`](https://github.com/NixOS/nixpkgs/commit/e8fadeb6b6ac2b9b24684506993dd452d0750530) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8fadeb6b6ac2b9b24684506993dd452d0750530..pull/508177/head))
Merge: [`dab586e223b10d499fdb182366f6c3f3f854b51b`](https://github.com/NixOS/nixpkgs/commit/dab586e223b10d499fdb182366f6c3f3f854b51b)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24172760974

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- prometheus
- prometheus.cli
- prometheus.doc

---

Error logs: `x86_64-linux`

prometheus
<pre>ok  	github.com/prometheus/prometheus/util/annotations	0.004s
ok  	github.com/prometheus/prometheus/util/compression	0.006s
ok  	github.com/prometheus/prometheus/util/convertnhcb	0.004s
ok  	github.com/prometheus/prometheus/util/fmtutil	0.004s
ok  	github.com/prometheus/prometheus/util/fuzzing	0.112s
ok  	github.com/prometheus/prometheus/util/httputil	0.010s
ok  	github.com/prometheus/prometheus/util/junitxml	0.002s
ok  	github.com/prometheus/prometheus/util/logging	0.206s
ok  	github.com/prometheus/prometheus/util/namevalidationutil	0.004s
ok  	github.com/prometheus/prometheus/util/netconnlimit	0.608s
ok  	github.com/prometheus/prometheus/util/notifications	0.306s
ok  	github.com/prometheus/prometheus/util/pool	0.003s
--- FAIL: TestFsType (0.00s)
    statfs_unix_test.go:35:
        	Error Trace:	/build/source/util/runtime/statfs_unix_test.go:35
        	Error:      	Expect &quot;9123683e&quot; to match &quot;^[A-Z][A-Z0-9_]*_MAGIC$&quot;
        	Test:       	TestFsType
FAIL
FAIL	github.com/prometheus/prometheus/util/runtime	0.004s
FAIL</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- prometheus
- prometheus.cli
- prometheus.doc

---

Error logs: `aarch64-linux`

prometheus
<pre>ok  	github.com/prometheus/prometheus/util/annotations	0.004s
ok  	github.com/prometheus/prometheus/util/compression	0.005s
ok  	github.com/prometheus/prometheus/util/convertnhcb	0.004s
ok  	github.com/prometheus/prometheus/util/fmtutil	0.004s
ok  	github.com/prometheus/prometheus/util/fuzzing	0.077s
ok  	github.com/prometheus/prometheus/util/httputil	0.009s
ok  	github.com/prometheus/prometheus/util/junitxml	0.002s
ok  	github.com/prometheus/prometheus/util/logging	0.205s
ok  	github.com/prometheus/prometheus/util/namevalidationutil	0.003s
ok  	github.com/prometheus/prometheus/util/netconnlimit	0.608s
ok  	github.com/prometheus/prometheus/util/notifications	0.306s
ok  	github.com/prometheus/prometheus/util/pool	0.003s
--- FAIL: TestFsType (0.00s)
    statfs_unix_test.go:35:
        	Error Trace:	/build/source/util/runtime/statfs_unix_test.go:35
        	Error:      	Expect &quot;9123683e&quot; to match &quot;^[A-Z][A-Z0-9_]*_MAGIC$&quot;
        	Test:       	TestFsType
FAIL
FAIL	github.com/prometheus/prometheus/util/runtime	0.003s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- prometheus
- prometheus.cli
- prometheus.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- prometheus
- prometheus.cli
- prometheus.doc
