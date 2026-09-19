From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Sat, 19 Sep 2026 14:32:06 +0000
Message-ID: <533497.c5742681803@nixpkgs.nixlore.dev>
In-Reply-To: <533497@nixpkgs.nixlore.dev>
References: <533497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533497#issuecomment-5742681803
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533497 --package sunshine --package nixosTests.sunshine`
Commit: `44fdaa24e2e77a9fef1d3b62f74fa60e0c16e52b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.sunshine

  ✅ 1 package built:

- sunshine

---

nixosTests.sunshine
<pre>sunshine #   0      0   0      0   0      0      0      0                              0
sunshine # curl: (22) The requested URL returned error: 400
sunshine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 16, in &lt;module&gt;
!!!     sunshine.succeed(&quot;curl --fail --insecure -u sunshine:sunshine -H &#x27;Content-Type: application/json&#x27; -d &#x27;{\&quot;pin\&quot;:\&quot;1234\&quot;,\&quot;name\&quot;:\&quot;sunshine\&quot;}&#x27; https://localhost:47990/api/pin&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail --insecure -u sunshine:sunshine -H &#x27;Content-Type: application/json&#x27; -d &#x27;{&quot;pin&quot;:&quot;1234&quot;,&quot;name&quot;:&quot;sunshine&quot;}&#x27; https://localhost:47990/api/pin` failed (exit code 22)
cleanup
kill QemuMachine (pid 48)
moonlight # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
moonlight # [2026-09-19T14:31:47Z INFO  virtiofsd] Client disconnected, shutting down
moonlight # [2026-09-19T14:31:47Z INFO  virtiofsd] Client disconnected, shutting down
moonlight # [2026-09-19T14:31:47Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 47)
sunshine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
sunshine # [2026-09-19T14:31:48Z INFO  virtiofsd] Client disconnected, shutting down
sunshine # [2026-09-19T14:31:48Z INFO  virtiofsd] Client disconnected, shutting down
sunshine # [2026-09-19T14:31:48Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.32 seconds)</pre>
