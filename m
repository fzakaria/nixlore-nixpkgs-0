From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodebb: init at 4.15.1
Date: Mon, 31 Aug 2026 22:33:37 +0000
Message-ID: <556079.c5485677989@nixpkgs.nixlore.dev>
In-Reply-To: <556079@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079#issuecomment-5485677989
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556079 --package nixosTests.nodebb`
Commit: `a3ff2815824d242e826f7c2fb7d781238e74aaee`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.nodebb

---

nixosTests.nodebb
<pre>machine # [  898.536413] nodebb-pre-start[6762]:     at Themes.set (/var/lib/nodebb/src/meta/themes.js:113:12)
machine # [  898.536955] nodebb-pre-start[6762]:     at async enableDefaultTheme (/var/lib/nodebb/src/install.js:270:2)
machine # [  898.537522] nodebb-pre-start[6762]:     at async install.setup (/var/lib/nodebb/src/install.js:627:3)
machine # [  898.538081] nodebb-pre-start[6762]:     at async Object.setup (/var/lib/nodebb/src/cli/setup.js:30:15)
machine # [  898.549401] systemd[1]: nodebb.service: Control process exited, code=exited, status=1/FAILURE
machine # [  898.550316] systemd[1]: nodebb.service: Failed with result &#x27;exit-code&#x27;.
machine # [  898.551362] systemd[1]: Failed to start NodeBB.
machine # [  898.551931] systemd[1]: nodebb.service: Consumed 1.591s CPU time over 10.411s wall clock time, 170.5M memory peak, 8K written to disk.
machine # [  900.220522] systemd[1]: Starting Cleanup of Temporary Directories...
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
!!!     machine.wait_for_unit(&quot;nodebb.service&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.65 seconds (timeout=900.0)
cleanup
kill QemuMachine (pid 48)
machine # [  900.263071] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  900.263995] systemd[1]: Finished Cleanup of Temporary Directories.
machine # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.14 seconds)</pre>
