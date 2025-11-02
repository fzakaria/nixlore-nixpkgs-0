From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backrest: 1.9.2 -> 1.10.1
Date: Sun, 02 Nov 2025 11:20:14 +0000
Message-ID: <457701.c3477878957@nixpkgs.nixlore.dev>
In-Reply-To: <457701@nixpkgs.nixlore.dev>
References: <457701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457701#issuecomment-3477878957
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457701`
Commit: [`7f89ec838a10595141645f7cee7f474b914db543`](https://github.com/NixOS/nixpkgs/commit/7f89ec838a10595141645f7cee7f474b914db543) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f89ec838a10595141645f7cee7f474b914db543..pull/457701/head))
Merge: [`fbe750fa205b7f55d9aa25ba900f706c4cde2bef`](https://github.com/NixOS/nixpkgs/commit/fbe750fa205b7f55d9aa25ba900f706c4cde2bef)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19011318282

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- backrest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- backrest

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- backrest

---

Error logs: `x86_64-darwin`

backrest
<pre>ok  	github.com/garethgeorge/backrest/internal/cryptoutil	0.826s
ok  	github.com/garethgeorge/backrest/internal/eventemitter	0.435s
ok  	github.com/garethgeorge/backrest/internal/hook	1.096s
ok  	github.com/garethgeorge/backrest/internal/hook/types	1.508s
ok  	github.com/garethgeorge/backrest/internal/kvstore	1.758s
ok  	github.com/garethgeorge/backrest/internal/logstore	2.007s
ok  	github.com/garethgeorge/backrest/internal/oplog/sqlitestore	2.293s
ok  	github.com/garethgeorge/backrest/internal/oplog/storetests	3.352s
ok  	github.com/garethgeorge/backrest/internal/orchestrator	4.505s
ok  	github.com/garethgeorge/backrest/internal/orchestrator/repo	12.636s
ok  	github.com/garethgeorge/backrest/internal/orchestrator/tasks	2.275s
ok  	github.com/garethgeorge/backrest/internal/protoutil	0.700s
ok  	github.com/garethgeorge/backrest/internal/queue	3.485s
ok  	github.com/garethgeorge/backrest/internal/resticinstaller	0.383s
ok  	github.com/garethgeorge/backrest/pkg/restic	29.149s
--- FAIL: TestFirstRun (11.94s)
    first_run_test.go:48: failed to listen: listen tcp :0: bind: operation not permitted
FAIL
FAIL	github.com/garethgeorge/backrest/test/e2e	12.723s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- backrest

---

Error logs: `aarch64-darwin`

backrest
<pre>ok  	github.com/garethgeorge/backrest/internal/cryptoutil	0.014s
ok  	github.com/garethgeorge/backrest/internal/eventemitter	0.069s
ok  	github.com/garethgeorge/backrest/internal/hook	0.017s
ok  	github.com/garethgeorge/backrest/internal/hook/types	0.019s
ok  	github.com/garethgeorge/backrest/internal/kvstore	0.547s
ok  	github.com/garethgeorge/backrest/internal/logstore	0.732s
ok  	github.com/garethgeorge/backrest/internal/oplog/sqlitestore	0.577s
ok  	github.com/garethgeorge/backrest/internal/oplog/storetests	1.058s
ok  	github.com/garethgeorge/backrest/internal/orchestrator	3.077s
ok  	github.com/garethgeorge/backrest/internal/orchestrator/repo	12.327s
ok  	github.com/garethgeorge/backrest/internal/orchestrator/tasks	0.588s
ok  	github.com/garethgeorge/backrest/internal/protoutil	0.018s
ok  	github.com/garethgeorge/backrest/internal/queue	3.010s
ok  	github.com/garethgeorge/backrest/internal/resticinstaller	0.010s
ok  	github.com/garethgeorge/backrest/pkg/restic	23.175s
--- FAIL: TestFirstRun (3.51s)
    first_run_test.go:48: failed to listen: listen tcp :0: bind: operation not permitted
FAIL
FAIL	github.com/garethgeorge/backrest/test/e2e	3.525s
FAIL</pre>
