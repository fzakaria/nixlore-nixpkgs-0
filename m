From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.32.6 -> 2.33.7
Date: Sun, 09 Aug 2026 11:13:33 +0000
Message-ID: <550691.c5231209625@nixpkgs.nixlore.dev>
In-Reply-To: <550691@nixpkgs.nixlore.dev>
References: <550691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550691#issuecomment-5231209625
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550691 --package nixosTests.n8n`
Commit: `b4452777532632af0f5f9a8c3383ec6931d2932d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.n8n

---

nixosTests.n8n
<pre>machine_simple # [ 3598.265058] n8n[10531]: Task runner has restarted 28 times within 1.081 seconds. This is an abnormally high restart rate that suggests a bug or other issue is preventing your runner process from starting up. If this issues persists, please file a report at: https://github.com/n8n-io/n8n/issues
machine_simple # [ 3598.268746] n8n[10531]: Error: Task runner has restarted 28 times within 1.081 seconds. This is an abnormally high restart rate that suggests a bug or other issue is preventing your runner process from starting up. If this issues persists, please file a report at: https://github.com/n8n-io/n8n/issues
machine_simple # [ 3598.272922] n8n[10531]:     at JsTaskRunnerProcess.&lt;anonymous&gt; (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-restart-loop-detector.js:20:52)
machine_simple # [ 3598.275569] n8n[10531]:     at JsTaskRunnerProcess.emit (node:events:521:24)
machine_simple # [ 3598.276719] n8n[10531]:     at JsTaskRunnerProcess.emit (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/@n8n/backend-common/dist/typed-emitter.js:20:22)
machine_simple # [ 3598.279814] n8n[10531]:     at JsTaskRunnerProcess.onProcessExit (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-base.js:113:14)
machine_simple # [ 3598.282374] n8n[10531]:     at onExit (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-base.js:142:26)
machine_simple # [ 3598.284557] n8n[10531]:     at ChildProcess.&lt;anonymous&gt; (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-base.js:149:21)
machine_simple # [ 3598.287075] n8n[10531]:     at ChildProcess.emit (node:events:509:28)
machine_simple # [ 3598.288639] n8n[10531]:     at Process.ChildProcess._handle.onexit (node:internal/child_process:293:12)
machine_simple # [ 3598.290296] n8n[10531]:     at onErrorNT (node:internal/child_process:508:16)
machine_simple # [ 3598.291588] n8n[10531]:     at processTicksAndRejections (node:internal/process/task_queues:90:21)
machine_simple # [ 3598.333474] systemd[1]: n8n.service: Main process exited, code=exited, status=1/FAILURE
machine_simple # [ 3598.335117] systemd[1]: n8n.service: Failed with result &#x27;exit-code&#x27;.
machine_simple # [ 3598.336957] systemd[1]: n8n.service: Consumed 7.147s CPU time over 13.614s wall clock time, 389.3M memory peak.
machine_simple # [ 3598.638346] systemd[1]: n8n.service: Scheduled restart job, restart counter is at 221.
machine_simple # [ 3598.643782] systemd[1]: Started n8n service.
kill QemuMachine (pid 47)
machine_simple # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/bin/python3.14)
Terminated                 /nix/store/9j709v1a6jv25s8cqr9yxbdgksnkyw1w-nixos-test-driver-n8n/bin/nixos-test-driver -o $out</pre>
