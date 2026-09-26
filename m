From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Sat, 26 Sep 2026 22:46:14 +0000
Message-ID: <567242.c5850594528@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5850594528
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --package nixosTests.paperclip`
Commit: [`55c67cc8476d29ce1c2c0b92d139c99b4a1b04c4`](https://github.com/NixOS/nixpkgs/commit/55c67cc8476d29ce1c2c0b92d139c99b4a1b04c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55c67cc8476d29ce1c2c0b92d139c99b4a1b04c4..pull/567242/head))
Merge: [`4773e0a6912d2d173e6f2bb2c525bfe2e46e3348`](https://github.com/NixOS/nixpkgs/commit/4773e0a6912d2d173e6f2bb2c525bfe2e46e3348)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36276461623

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.paperclip

---

Error logs: `x86_64-linux`

nixosTests.paperclip
<pre>controller # curl:[   51.721924] paperclip-deployment[956]: {&quot;level&quot;:40,&quot;time&quot;:1790462747632,&quot;pid&quot;:956,&quot;hostname&quot;:&quot;controller&quot;,&quot;req&quot;:{&quot;id&quot;:4,&quot;method&quot;:&quot;GET&quot;,&quot;url&quot;:&quot;/api/auth/get-session&quot;,&quot;params&quot;:{},&quot;headers&quot;:{&quot;host&quot;:&quot;controller:3115&quot;,&quot;user-agent&quot;:&quot;curl/8.22.0&quot;,&quot;accept&quot;:&quot;*/*&quot;},&quot;remoteAddress&quot;:&quot;127.0.0.1&quot;,&quot;remotePort&quot;:60190},&quot;routePath&quot;:&quot;/get-session&quot;,&quot;res&quot;:{&quot;statusCode&quot;:401,&quot;headers&quot;:{&quot;x-powered-by&quot;:&quot;Express&quot;,&quot;content-type&quot;:&quot;application/json; charset=utf-8&quot;,&quot;content-length&quot;:&quot;41&quot;,&quot;etag&quot;:&quot;W/\&quot;29-bKDQy8JRU1JyDsxM4DcYf0xmhrw\&quot;&quot;}},&quot;responseTime&quot;:4,&quot;msg&quot;:&quot;GET /api/auth/get-session 401&quot;}
controller #  (22) The requested URL returned error: 401
controller: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 16, in &lt;module&gt;
!!!     controller.succeed(&quot;curl -fsS -b /run/board-cookies http://controller:3115/api/auth/get-session &gt; /run/board-session.json&quot;)
!!!
!!! RequestedAssertionFailed: command `curl -fsS -b /run/board-cookies http://controller:3115/api/auth/get-session &gt; /run/board-session.json` failed (exit code 22)
cleanup
kill QemuMachine (pid 87)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
controller # [2026-09-26T22:45:48Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-26T22:45:48Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-09-26T22:45:48Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
worker # [2026-09-26T22:45:48Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-26T22:45:48Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-09-26T22:45:48Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.30 seconds)</pre>
