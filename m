From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Fri, 02 Oct 2026 11:31:24 +0000
Message-ID: <567242.c5951453694@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5951453694
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`46da4a722386c3d4b9a7117343fe6b56b1b3230e`](https://github.com/NixOS/nixpkgs/commit/46da4a722386c3d4b9a7117343fe6b56b1b3230e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46da4a722386c3d4b9a7117343fe6b56b1b3230e..pull/567242/head))
Merge: [`309ebca1398581d1fb5b611d499022a840a954ef`](https://github.com/NixOS/nixpkgs/commit/309ebca1398581d1fb5b611d499022a840a954ef)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36998129447

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/34fiyqjqxh7bq23312r7al6psgfarzcs-paperclip-0.3.1-unstable-2026-09-30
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
<pre>controller # [  185.619629] paperclip-deployment[1295]: {&quot;level&quot;:30,&quot;time&quot;:1790939957784,&quot;pid&quot;:1295,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:127,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/8d2d18bb-7028-4c58-bba9-7e6f58f0383c&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:53404},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8521&quot;,&quot;etag&quot;:&quot;W/\&quot;2149-qGm3k1lu8XuMAHvWyPGjmDR6fX0\&quot;&quot;}},&quot;responseTime&quot;:15,&quot;msg&quot;:&quot;GET /heartbeat-runs/8d2d18bb-7028-4c58-bba9-7e6f58f0383c 200&quot;}
controller # [  186.691861] paperclip-deployment[1295]: {&quot;level&quot;:30,&quot;time&quot;:1790939958856,&quot;pid&quot;:1295,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:128,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/8d2d18bb-7028-4c58-bba9-7e6f58f0383c&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:53406},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8521&quot;,&quot;etag&quot;:&quot;W/\&quot;2149-qGm3k1lu8XuMAHvWyPGjmDR6fX0\&quot;&quot;}},&quot;responseTime&quot;:16,&quot;msg&quot;:&quot;GET /heartbeat-runs/8d2d18bb-7028-4c58-bba9-7e6f58f0383c 200&quot;}
controller # [  187.765187] paperclip-deployment[1295]: {&quot;level&quot;:30,&quot;time&quot;:1790939959929,&quot;pid&quot;:1295,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:129,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/8d2d18bb-7028-4c58-bba9-7e6f58f0383c&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:53414},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8521&quot;,&quot;etag&quot;:&quot;W/\&quot;2149-J1hhFX8F0wT5b4Dz9eVgZLTJU0A\&quot;&quot;}},&quot;responseTime&quot;:15,&quot;msg&quot;:&quot;GET /heartbeat-runs/8d2d18bb-7028-4c58-bba9-7e6f58f0383c 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 52, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{active_id} | jq -e &#x27;.status == \&quot;cancelled\&quot; and .resultJson.executionCancellation.state == \&quot;acknowledged\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.49 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 85)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-10-02T11:19:20Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-02T11:19:20Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-02T11:19:20Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-10-02T11:19:20Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-02T11:19:20Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-02T11:19:20Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.44 seconds)</pre>
