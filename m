From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sun, 27 Sep 2026 00:12:11 +0000
Message-ID: <567242.c5851169531@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5851169531
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --package nixosTests.paperclip`
Commit: [`be6f1ccfcc58aaf1b0ed0fc5f4cc97c80ce61171`](https://github.com/NixOS/nixpkgs/commit/be6f1ccfcc58aaf1b0ed0fc5f4cc97c80ce61171) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be6f1ccfcc58aaf1b0ed0fc5f4cc97c80ce61171..pull/567242/head))
Merge: [`ab0332edb8be724d26dc06fd99ebfef9be690945`](https://github.com/NixOS/nixpkgs/commit/ab0332edb8be724d26dc06fd99ebfef9be690945)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36280587299

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.paperclip

---

Error logs: `x86_64-linux`

nixosTests.paperclip
<pre>controller # [  289.763456] paperclip-deployment[2116]: {&quot;level&quot;:30,&quot;time&quot;:1790467902857,&quot;pid&quot;:2116,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:107,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/2e27f1d8-bdcb-4762-b080-7ceb0ca06b8e&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:58344},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8139&quot;,&quot;etag&quot;:&quot;W/\&quot;1fcb-g4B8FfkMIjl62eHJh8LRkwMIOFY\&quot;&quot;}},&quot;responseTime&quot;:51,&quot;msg&quot;:&quot;GET /heartbeat-runs/2e27f1d8-bdcb-4762-b080-7ceb0ca06b8e 200&quot;}
controller # [  290.901918] paperclip-deployment[2116]: {&quot;level&quot;:30,&quot;time&quot;:1790467903996,&quot;pid&quot;:2116,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:108,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/2e27f1d8-bdcb-4762-b080-7ceb0ca06b8e&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:58350},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8139&quot;,&quot;etag&quot;:&quot;W/\&quot;1fcb-1ZWPxvDv0A4PX1pOyNJtMllnrSI\&quot;&quot;}},&quot;responseTime&quot;:53,&quot;msg&quot;:&quot;GET /heartbeat-runs/2e27f1d8-bdcb-4762-b080-7ceb0ca06b8e 200&quot;}
controller # [  292.028880] paperclip-deployment[2116]: {&quot;level&quot;:30,&quot;time&quot;:1790467905122,&quot;pid&quot;:2116,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:109,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/heartbeat-runs/2e27f1d8-bdcb-4762-b080-7ceb0ca06b8e&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;localhost:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;,&quot;cookie&quot;:&quot;[Redacted]&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:58352},&quot;res&quot;:{&quot;statusCode&quot;:200,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;8139&quot;,&quot;etag&quot;:&quot;W/\&quot;1fcb-9BIgDbo0iFxNQRaPB6d3pxN7fOc\&quot;&quot;}},&quot;responseTime&quot;:33,&quot;msg&quot;:&quot;GET /heartbeat-runs/2e27f1d8-bdcb-4762-b080-7ceb0ca06b8e 200&quot;}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 69, in &lt;module&gt;
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{crash_id} | jq -e &#x27;.status == \&quot;failed\&quot; and .errorCode == \&quot;process_lost\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.63 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 84)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
controller # [2026-09-27T00:11:45Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-27T00:11:45Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-27T00:11:45Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
worker # [2026-09-27T00:11:45Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-27T00:11:45Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-27T00:11:45Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.27 seconds)</pre>
