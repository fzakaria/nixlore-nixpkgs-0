From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 03 Oct 2026 08:33:16 +0000
Message-ID: <567242.c5967218760@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5967218760
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`3a2c68e5bba912145d637bd67ca591e41866f190`](https://github.com/NixOS/nixpkgs/commit/3a2c68e5bba912145d637bd67ca591e41866f190) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a2c68e5bba912145d637bd67ca591e41866f190..pull/567242/head))
Merge: [`22af2c665d80587506ec7d4cf79bb210ca76e66e`](https://github.com/NixOS/nixpkgs/commit/22af2c665d80587506ec7d4cf79bb210ca76e66e)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37108159873

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/liqdw89knhkx1k41h19qykgdf31kk059-paperclip-0.3.1-unstable-2026-10-03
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
<pre>controller # [  261.951428] paperclip-deployment[1996]: {&quot;level&quot;:30,&quot;time&quot;:1791016103352,&quot;pid&quot;:1996,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:112,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/1749fa7e-b92f-4257-a9a8-ec1ab165f9c8&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:57022},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8486&quot;,&quot;etag&quot;:&quot;W/\&quot;2126-w2/lHmlpRxSnLrBbhqqPUTT8fxM\&quot;&quot;}},&quot;responseTime&quot;:20,&quot;msg&quot;:&quot;GET /heartbeat-runs/1749fa7e-b92f-4257-a9a8-ec1ab165f9c8 200&quot;}
controller # [  263.095695] paperclip-deployment[1996]: {&quot;level&quot;:30,&quot;time&quot;:1791016104495,&quot;pid&quot;:1996,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:113,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/1749fa7e-b92f-4257-a9a8-ec1ab165f9c8&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:57028},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8486&quot;,&quot;etag&quot;:&quot;W/\&quot;2126-w2/lHmlpRxSnLrBbhqqPUTT8fxM\&quot;&quot;}},&quot;responseTime&quot;:46,&quot;msg&quot;:&quot;GET /heartbeat-runs/1749fa7e-b92f-4257-a9a8-ec1ab165f9c8 200&quot;}
controller # [  264.200219] paperclip-deployment[1996]: {&quot;level&quot;:30,&quot;time&quot;:1791016105600,&quot;pid&quot;:1996,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:114,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/1749fa7e-b92f-4257-a9a8-ec1ab165f9c8&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:38778},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8486&quot;,&quot;etag&quot;:&quot;W/\&quot;2126-w2/lHmlpRxSnLrBbhqqPUTT8fxM\&quot;&quot;}},&quot;responseTime&quot;:20,&quot;msg&quot;:&quot;GET /heartbeat-runs/1749fa7e-b92f-4257-a9a8-ec1ab165f9c8 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 81, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e &#x27;.status == \&quot;running\&quot; and .errorCode == \&quot;remote_owner_unverified\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.47 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 86)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-10-03T08:28:25Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-03T08:28:25Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-03T08:28:25Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-10-03T08:28:26Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-03T08:28:26Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-03T08:28:26Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.60 seconds)</pre>
