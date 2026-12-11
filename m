From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.readme-renderer: 45.0 -> 46.0, correct optional-dependencies, fail hard if optional dependencies are missing
Date: Fri, 11 Dec 2026 01:24:53 +0000
Message-ID: <600034.c7606443122@nixpkgs.nixlore.dev>
In-Reply-To: <600034@nixpkgs.nixlore.dev>
References: <600034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600034#issuecomment-7606443122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600034 --package mailman-web.tests`
Commit: `1100eda2efac4d81a56fcf43ee91dda2ddff858e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mailman-web.tests.mailman

---

mailman-web.tests.mailman
<pre>Referrer-Policy: same-origin
Cross-Origin-Opener-Policy: same-origin
X-Frame-Options: DENY
Vary: Accept-Language, Cookie
Content-Language: en

[169.61s] !!! Test &quot;Postorius&quot; failed with error: &quot;command `curl --fail-with-body -sILS http://localhost/` failed (exit code 22)&quot;
[169.61s] !!! Traceback (most recent call last):
[169.61s] !!!   File &quot;&lt;string&gt;&quot;, line 27, in &lt;module&gt;
[169.61s] !!!     machine.succeed(&quot;curl --fail-with-body -sILS http://localhost/&quot;)
[169.61s] !!!
[169.61s] !!! RequestedAssertionFailed: command `curl --fail-with-body -sILS http://localhost/` failed (exit code 22)
[169.61s] cleanup
[169.61s] kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/640w04dkwzx66lfzffjiz8h5a4kcgwvf-python3-3.14.11/bin/python3.14)
machine # [2026-12-11T01:24:50Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-11T01:24:50Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-11T01:24:50Z INFO  virtiofsd] Client disconnected, shutting down
[170.35s] (finished: cleanup, in 0.75 seconds)</pre>
