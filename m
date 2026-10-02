From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Fri, 02 Oct 2026 23:50:02 +0000
Message-ID: <567242.c5963268929@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5963268929
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`e81f0d161e38d7c34f82535a9bb93c12a5024ea5`](https://github.com/NixOS/nixpkgs/commit/e81f0d161e38d7c34f82535a9bb93c12a5024ea5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e81f0d161e38d7c34f82535a9bb93c12a5024ea5..pull/567242/head))
Merge: [`c933b6303815291a1122f47b5db7a04630ce6f01`](https://github.com/NixOS/nixpkgs/commit/c933b6303815291a1122f47b5db7a04630ce6f01)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37077185129

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/bwgfiy386ivfjh0h64r49mj191nx56sj-paperclip-0.3.1-unstable-2026-10-02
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
<pre>controller # [  214.385971] paperclip-deployment[1602]: {&quot;level&quot;:30,&quot;time&quot;:1790984704711,&quot;pid&quot;:1602,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:113,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/af35f013-6fc5-4388-a127-bd9bee8bf8b0&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:42910},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8550&quot;,&quot;etag&quot;:&quot;W/\&quot;2166-OHsC5bMG6sjCO00/fY6E6o3+PBA\&quot;&quot;}},&quot;responseTime&quot;:15,&quot;msg&quot;:&quot;GET /heartbeat-runs/af35f013-6fc5-4388-a127-bd9bee8bf8b0 200&quot;}
controller # [  215.470984] paperclip-deployment[1602]: {&quot;level&quot;:30,&quot;time&quot;:1790984705796,&quot;pid&quot;:1602,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:114,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/af35f013-6fc5-4388-a127-bd9bee8bf8b0&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:42912},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8550&quot;,&quot;etag&quot;:&quot;W/\&quot;2166-OHsC5bMG6sjCO00/fY6E6o3+PBA\&quot;&quot;}},&quot;responseTime&quot;:30,&quot;msg&quot;:&quot;GET /heartbeat-runs/af35f013-6fc5-4388-a127-bd9bee8bf8b0 200&quot;}
controller # [  216.551727] paperclip-deployment[1602]: {&quot;level&quot;:30,&quot;time&quot;:1790984706877,&quot;pid&quot;:1602,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:115,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/af35f013-6fc5-4388-a127-bd9bee8bf8b0&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:42914},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8550&quot;,&quot;etag&quot;:&quot;W/\&quot;2166-OHsC5bMG6sjCO00/fY6E6o3+PBA\&quot;&quot;}},&quot;responseTime&quot;:14,&quot;msg&quot;:&quot;GET /heartbeat-runs/af35f013-6fc5-4388-a127-bd9bee8bf8b0 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{restart_id} | jq -e &#x27;.status == \&quot;cancelled\&quot; and .resultJson.executionCancellation.state == \&quot;acknowledged\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.74 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 86)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-10-02T23:45:07Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-02T23:45:07Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-02T23:45:07Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-10-02T23:45:08Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-02T23:45:08Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-02T23:45:08Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.51 seconds)</pre>
