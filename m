From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: fix nixos test
Date: Thu, 26 Mar 2026 15:46:46 +0000
Message-ID: <503262.c4136111298@nixpkgs.nixlore.dev>
In-Reply-To: <503262@nixpkgs.nixlore.dev>
References: <503262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503262#issuecomment-4136111298
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503262 -p repath-studio -p repath-studio.passthru.tests`
Commit: [`cc1cf1409c4dbc1c67e79a7c4d789bf33f530935`](https://github.com/NixOS/nixpkgs/commit/cc1cf1409c4dbc1c67e79a7c4d789bf33f530935) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc1cf1409c4dbc1c67e79a7c4d789bf33f530935..pull/503262/head))
Merge: [`d9efd8cfb32549ec8ff92e197f93f343f5600383`](https://github.com/NixOS/nixpkgs/commit/d9efd8cfb32549ec8ff92e197f93f343f5600383)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23603126303

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- repath-studio
- repath-studio.passthru.tests.repath-studio

---
### `aarch64-linux`

  :x: 1 package failed to build:

- repath-studio.passthru.tests.repath-studio

  :white_check_mark: 1 package built:

- repath-studio

---

Error logs: `aarch64-linux`

repath-studio.passthru.tests.repath-studio
<pre>machine # [  318.357455] su[1659]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  319.253851] su[1659]: pam_unix(su:session): session closed for user alice
machine: (finished: must succeed: su - alice -c &#x27;DISPLAY=:0 xdotool mousemove --sync 975 745 click 1&#x27;, in 2.33 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 2.56 seconds)
machine: must succeed: cat /tmp/saved.rps
machine # cat: /tmp/saved.rps: No such file or directory
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     print(machine.succeed(&quot;cat /tmp/saved.rps&quot;))
!!!
!!! RequestedAssertionFailed: command `cat /tmp/saved.rps` failed (exit code 1)
cleanup
kill QemuMachine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>
