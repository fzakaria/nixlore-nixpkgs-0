From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Wed, 30 Sep 2026 14:37:19 +0000
Message-ID: <567242.c5913485880@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5913485880
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`eddb4dfdc5db39848349885fa061409535c1b4eb`](https://github.com/NixOS/nixpkgs/commit/eddb4dfdc5db39848349885fa061409535c1b4eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eddb4dfdc5db39848349885fa061409535c1b4eb..pull/567242/head))
Merge: [`6ecee3c88043559c54e2cff44c5a0caecfa79483`](https://github.com/NixOS/nixpkgs/commit/6ecee3c88043559c54e2cff44c5a0caecfa79483)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36717281848

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/mdhnq983z0vb057831qllj9ff0rrl3fa-paperclip-0.3.1-unstable-2026-09-30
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
<pre>controller # [  213.294652] paperclip-deployment[1380]: {&quot;level&quot;:30,&quot;time&quot;:1790775581062,&quot;pid&quot;:1380,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:123,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/3cd1afe3-4e34-4f2e-99e9-583f666ed7d0&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:39930},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8489&quot;,&quot;etag&quot;:&quot;W/\&quot;2129-iWg2h7pCs+CuhmaFfAkeaEkFRQ8\&quot;&quot;}},&quot;responseTime&quot;:28,&quot;msg&quot;:&quot;GET /heartbeat-runs/3cd1afe3-4e34-4f2e-99e9-583f666ed7d0 200&quot;}
controller # [  214.441903] paperclip-deployment[1380]: {&quot;level&quot;:30,&quot;time&quot;:1790775582209,&quot;pid&quot;:1380,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:124,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/3cd1afe3-4e34-4f2e-99e9-583f666ed7d0&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:39944},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8489&quot;,&quot;etag&quot;:&quot;W/\&quot;2129-iWg2h7pCs+CuhmaFfAkeaEkFRQ8\&quot;&quot;}},&quot;responseTime&quot;:58,&quot;msg&quot;:&quot;GET /heartbeat-runs/3cd1afe3-4e34-4f2e-99e9-583f666ed7d0 200&quot;}
controller # [  215.554620] paperclip-deployment[1380]: {&quot;level&quot;:30,&quot;time&quot;:1790775583321,&quot;pid&quot;:1380,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:125,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/3cd1afe3-4e34-4f2e-99e9-583f666ed7d0&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:39954},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8489&quot;,&quot;etag&quot;:&quot;W/\&quot;2129-iWg2h7pCs+CuhmaFfAkeaEkFRQ8\&quot;&quot;}},&quot;responseTime&quot;:28,&quot;msg&quot;:&quot;GET /heartbeat-runs/3cd1afe3-4e34-4f2e-99e9-583f666ed7d0 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 52, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{active_id} | jq -e &#x27;.status == \&quot;cancelled\&quot; and .resultJson.executionCancellation.state == \&quot;acknowledged\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.39 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 85)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
controller # [2026-09-30T13:39:43Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T13:39:43Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-30T13:39:43Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
worker # [2026-09-30T13:39:43Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T13:39:43Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-30T13:39:43Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.30 seconds)</pre>
