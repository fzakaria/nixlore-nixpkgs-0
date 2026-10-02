From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Fri, 02 Oct 2026 12:54:58 +0000
Message-ID: <567242.c5952807603@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5952807603
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`5a4bda16fa7bea1bdcb06abcb80d49445aee8cb6`](https://github.com/NixOS/nixpkgs/commit/5a4bda16fa7bea1bdcb06abcb80d49445aee8cb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a4bda16fa7bea1bdcb06abcb80d49445aee8cb6..pull/567242/head))
Merge: [`bbf3e61d66c36d2f65cffdf11a1d1f433f8ed138`](https://github.com/NixOS/nixpkgs/commit/bbf3e61d66c36d2f65cffdf11a1d1f433f8ed138)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37005149182

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/dpm4kdfq119kc67ks8xhhaxbgjd6hl7b-paperclip-0.3.1-unstable-2026-09-30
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
<pre>controller # [  242.593803] paperclip-deployment[1712]: {&quot;level&quot;:30,&quot;time&quot;:1790944794511,&quot;pid&quot;:1712,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:110,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/3a7b4b86-2d70-43f4-a18c-e6cb59d22555&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:54162},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8550&quot;,&quot;etag&quot;:&quot;W/\&quot;2166-l2FmClFkhKEU1IJZV16t15J7l5Y\&quot;&quot;}},&quot;responseTime&quot;:20,&quot;msg&quot;:&quot;GET /heartbeat-runs/3a7b4b86-2d70-43f4-a18c-e6cb59d22555 200&quot;}
controller # [  243.705409] paperclip-deployment[1712]: {&quot;level&quot;:30,&quot;time&quot;:1790944795622,&quot;pid&quot;:1712,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:111,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/3a7b4b86-2d70-43f4-a18c-e6cb59d22555&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:50372},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8550&quot;,&quot;etag&quot;:&quot;W/\&quot;2166-l2FmClFkhKEU1IJZV16t15J7l5Y\&quot;&quot;}},&quot;responseTime&quot;:20,&quot;msg&quot;:&quot;GET /heartbeat-runs/3a7b4b86-2d70-43f4-a18c-e6cb59d22555 200&quot;}
controller # [  244.807873] paperclip-deployment[1712]: {&quot;level&quot;:30,&quot;time&quot;:1790944796725,&quot;pid&quot;:1712,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:112,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/3a7b4b86-2d70-43f4-a18c-e6cb59d22555&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:50380},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8550&quot;,&quot;etag&quot;:&quot;W/\&quot;2166-l2FmClFkhKEU1IJZV16t15J7l5Y\&quot;&quot;}},&quot;responseTime&quot;:21,&quot;msg&quot;:&quot;GET /heartbeat-runs/3a7b4b86-2d70-43f4-a18c-e6cb59d22555 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 60, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{restart_id} | jq -e &#x27;.status == \&quot;cancelled\&quot; and .resultJson.executionCancellation.state == \&quot;acknowledged\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.68 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 87)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-10-02T12:39:56Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-02T12:39:56Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-02T12:39:56Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-10-02T12:39:56Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-02T12:39:56Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-02T12:39:56Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.07 seconds)</pre>
