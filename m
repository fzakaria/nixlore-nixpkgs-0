From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: 0.4.13 -> 0.4.14
Date: Sun, 03 May 2026 04:05:34 +0000
Message-ID: <516029.c4365355432@nixpkgs.nixlore.dev>
In-Reply-To: <516029@nixpkgs.nixlore.dev>
References: <516029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516029#issuecomment-4365355432
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516029 -a repath-studio.passthru.tests`
Commit: [`864101c53604e9ec787fa494d0e9c15774061e0e`](https://github.com/NixOS/nixpkgs/commit/864101c53604e9ec787fa494d0e9c15774061e0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/864101c53604e9ec787fa494d0e9c15774061e0e..pull/516029/head))
Merge: [`6c93b90608e33473c0381995ea5608b2112d7de9`](https://github.com/NixOS/nixpkgs/commit/6c93b90608e33473c0381995ea5608b2112d7de9)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/25269210286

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
<pre>machine # [  369.166903] su[2403]: Successful su for alice by root
machine # [  369.317147] su[2403]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  369.947985] systemd[1]: Starting Hostname Service...
machine # [  370.123413] su[2403]: pam_unix(su:session): session closed for user alice
machine: (finished: must succeed: su - alice -c &#x27;DISPLAY=:0 xdotool mousemove --sync 975 745 click 1&#x27;, in 1.48 seconds)
machine: must succeed: sleep 2
machine # [  371.201386] systemd[1]: Started Hostname Service.
machine: (finished: must succeed: sleep 2, in 2.83 seconds)
machine: must succeed: cat /tmp/saved.rps
machine # cat: /tmp/saved.rps: No such file or directory
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 18, in &lt;module&gt;
!!!     print(machine.succeed(&quot;cat /tmp/saved.rps&quot;))
!!!
!!! RequestedAssertionFailed: command `cat /tmp/saved.rps` failed (exit code 1)
cleanup
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.20 seconds)</pre>
