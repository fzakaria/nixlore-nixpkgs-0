From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Wed, 30 Sep 2026 16:39:02 +0000
Message-ID: <567242.c5915564697@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5915564697
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`51e448fc7e4b10f5f0aff4fe639fdbab51a71dbc`](https://github.com/NixOS/nixpkgs/commit/51e448fc7e4b10f5f0aff4fe639fdbab51a71dbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51e448fc7e4b10f5f0aff4fe639fdbab51a71dbc..pull/567242/head))
Merge: [`8a89f0fc4ab538a2eea2486d9a067e67f96b6660`](https://github.com/NixOS/nixpkgs/commit/8a89f0fc4ab538a2eea2486d9a067e67f96b6660)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36743124882

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/l13m8dq1229dsznkv35m1vl2fnyc8k6x-paperclip-0.3.1-unstable-2026-09-30
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip

---

Error logs: `x86_64-linux`

nixosTests.paperclip
<pre>controller: must succeed: curl -fsS -X PATCH -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: http://localhost:3115&#x27; --data &#x27;{&quot;runtimeConfig&quot;:{&quot;heartbeat&quot;:{&quot;wakeOnDemand&quot;:true,&quot;maxConcurrentRuns&quot;:1}}&#x27; http://localhost:3115/api/agents/48b33946-5f94-4054-9189-859e22661b3e &gt; /run/serial-agent.json
controller # curl: (22) The requested URL returned error: 400
controller: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 64, in &lt;module&gt;
!!!     controller.succeed(f&quot;curl -fsS -X PATCH -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: {board_url}&#x27; --data &#x27;{{\&quot;runtimeConfig\&quot;:{{\&quot;heartbeat\&quot;:{{\&quot;wakeOnDemand\&quot;:true,\&quot;maxConcurrentRuns\&quot;:1}}}}&#x27; {board_url}/api/agents/{agent_id} &gt; /run/serial-agent.json&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -fsS -X PATCH -b /run/board-cookies -H &#x27;Content-Type: application/json&#x27; -H &#x27;Origin: http://localhost:3115&#x27; --data &#x27;{&quot;runtimeConfig&quot;:{&quot;heartbeat&quot;:{&quot;wakeOnDemand&quot;:true,&quot;maxConcurrentRuns&quot;:1}}&#x27; http://localhost:3115/api/agents/48b33946-5f94-4054-9189-859e22661b3e &gt; /run/serial-agent.json` failed (exit code 22)
cleanup
kill QemuMachine (pid 86)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-09-30T16:38:28Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T16:38:28Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T16:38:28Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-09-30T16:38:28Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T16:38:28Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T16:38:28Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.49 seconds)</pre>
