From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Wed, 30 Sep 2026 15:16:47 +0000
Message-ID: <567242.c5914192156@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5914192156
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`61d068cfaa28e9968c72826bf944cb5ad18c5e8e`](https://github.com/NixOS/nixpkgs/commit/61d068cfaa28e9968c72826bf944cb5ad18c5e8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61d068cfaa28e9968c72826bf944cb5ad18c5e8e..pull/567242/head))
Merge: [`8e2476698d31cc89c7e03b1ffd8d37bddde62537`](https://github.com/NixOS/nixpkgs/commit/8e2476698d31cc89c7e03b1ffd8d37bddde62537)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36726148750

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/ayj868x511j47l5akkn8slsnjqv6ajjn-paperclip-0.3.1-unstable-2026-09-30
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
<pre>controller # [  240.381796] paperclip-deployment[1695]: {&quot;level&quot;:30,&quot;time&quot;:1790780646558,&quot;pid&quot;:1695,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:110,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/efe35c7e-4d69-4aa3-9330-7c24c0615c75&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:33304},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8505&quot;,&quot;etag&quot;:&quot;W/\&quot;2139-rEkSwH09ZIeS/E7aijxj2PRYXiM\&quot;&quot;}},&quot;responseTime&quot;:23,&quot;msg&quot;:&quot;GET /heartbeat-runs/efe35c7e-4d69-4aa3-9330-7c24c0615c75 200&quot;}
controller # [  241.481925] paperclip-deployment[1695]: {&quot;level&quot;:30,&quot;time&quot;:1790780647659,&quot;pid&quot;:1695,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:111,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/efe35c7e-4d69-4aa3-9330-7c24c0615c75&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:33306},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8505&quot;,&quot;etag&quot;:&quot;W/\&quot;2139-rEkSwH09ZIeS/E7aijxj2PRYXiM\&quot;&quot;}},&quot;responseTime&quot;:19,&quot;msg&quot;:&quot;GET /heartbeat-runs/efe35c7e-4d69-4aa3-9330-7c24c0615c75 200&quot;}
controller # [  242.577376] paperclip-deployment[1695]: {&quot;level&quot;:30,&quot;time&quot;:1790780648754,&quot;pid&quot;:1695,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:112,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/efe35c7e-4d69-4aa3-9330-7c24c0615c75&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:33312},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8505&quot;,&quot;etag&quot;:&quot;W/\&quot;2139-rEkSwH09ZIeS/E7aijxj2PRYXiM\&quot;&quot;}},&quot;responseTime&quot;:20,&quot;msg&quot;:&quot;GET /heartbeat-runs/efe35c7e-4d69-4aa3-9330-7c24c0615c75 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{restart_id} | jq -e &#x27;.status == \&quot;cancelled\&quot; and .resultJson.executionCancellation.state == \&quot;acknowledged\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.92 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 82)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-09-30T15:04:08Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T15:04:08Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T15:04:08Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-09-30T15:04:09Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T15:04:09Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T15:04:09Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.60 seconds)</pre>
