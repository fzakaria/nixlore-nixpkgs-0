From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.18 -> 4.19
Date: Sat, 11 Apr 2026 11:32:55 +0000
Message-ID: <508217.c4229347417@nixpkgs.nixlore.dev>
In-Reply-To: <508217@nixpkgs.nixlore.dev>
References: <508217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508217#issuecomment-4229347417
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508217`
Commit: `1a2ffa77bc35e69f985769fcab13927f0e68957c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- seaweedfs

---

Error logs: `x86_64-linux`

seaweedfs
<pre>ok  	github.com/seaweedfs/seaweedfs/weed/mq/offset	0.014s
ok  	github.com/seaweedfs/seaweedfs/weed/mq/pub_balancer	0.017s
ok  	github.com/seaweedfs/seaweedfs/weed/mq/schema	0.005s
ok  	github.com/seaweedfs/seaweedfs/weed/mq/sub_coordinator	7.017s
ok  	github.com/seaweedfs/seaweedfs/weed/mq/topic	0.016s
ok  	github.com/seaweedfs/seaweedfs/weed/notification/kafka	0.003s
ok  	github.com/seaweedfs/seaweedfs/weed/notification/webhook	2.815s
ok  	github.com/seaweedfs/seaweedfs/weed/operation	13.325s
ok  	github.com/seaweedfs/seaweedfs/weed/pb	6.719s
ok  	github.com/seaweedfs/seaweedfs/weed/pb/filer_pb	0.008s
ok  	github.com/seaweedfs/seaweedfs/weed/pb/mq_agent_pb	0.002s
ok  	github.com/seaweedfs/seaweedfs/weed/pb/schema_pb	0.002s
ok  	github.com/seaweedfs/seaweedfs/weed/plugin/worker	0.120s
--- FAIL: TestExecuteCompletionOutputValues (0.00s)
    exec_test.go:2561: expected &#x27;snapshots_expired&#x27; key in metrics
    exec_test.go:2564: expected &#x27;files_deleted&#x27; key in metrics
    exec_test.go:2567: expected &#x27;duration_ms&#x27; key in metrics
FAIL
FAIL	github.com/seaweedfs/seaweedfs/weed/plugin/worker/iceberg	0.180s
FAIL</pre>
