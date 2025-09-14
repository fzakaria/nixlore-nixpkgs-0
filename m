From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: 0.1.6 -> 0.2.1
Date: Sun, 14 Sep 2025 22:45:30 +0000
Message-ID: <443004.c3289990463@nixpkgs.nixlore.dev>
In-Reply-To: <443004@nixpkgs.nixlore.dev>
References: <443004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443004#issuecomment-3289990463
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443004`
Commit: `1595d4bfdc4a08f71b0fc2c3dd71ec0433748610`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- prek

---

Error logs: `x86_64-linux`

prek
<pre>        PASS [   0.042s] prek::list list_with_hook_ids_filter
  Cancelling [ 00:00:00]   30/130: 2 running, 29 passed, 1 failed, 72 skipped

        PASS [   0.044s] prek::list list_with_language_filter
  Cancelling [ 00:00:00]   31/130: 1 running, 30 passed, 1 failed, 72 skipped

  Cancelling [ 00:00:00]   31/130: 1 running, 30 passed, 1 failed, 72 skipped

  Cancelling [ 00:00:00]   31/130: 1 running, 30 passed, 1 failed, 72 skipped

        PASS [   0.235s] prek::install workspace_install_hooks
  Cancelling [ 00:00:00]   32/130: 0 running, 31 passed, 1 failed, 72 skipped

------------
     Summary [   0.433s] 32/130 tests run: 31 passed, 1 failed, 72 skipped
        FAIL [   0.074s] prek::languages docker::workspace_docker
warning: 98/130 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:00]   32/130: 0 running, 31 passed, 1 failed, 72 skipped

error: test run failed</pre>
