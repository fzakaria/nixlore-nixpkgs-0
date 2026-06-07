From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: 0.4.14 -> 0.4.15
Date: Sun, 07 Jun 2026 02:37:23 +0000
Message-ID: <528865.c4641202287@nixpkgs.nixlore.dev>
In-Reply-To: <528865@nixpkgs.nixlore.dev>
References: <528865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528865#issuecomment-4641202287
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528865 -a repath-studio.passthru.tests`
Commit: [`16fbaedc1bb2fe457b981d7ea4cc0347fe4870c2`](https://github.com/NixOS/nixpkgs/commit/16fbaedc1bb2fe457b981d7ea4cc0347fe4870c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16fbaedc1bb2fe457b981d7ea4cc0347fe4870c2..pull/528865/head))
Merge: [`97fc20039f901ace0e646770614cfcc340d504da`](https://github.com/NixOS/nixpkgs/commit/97fc20039f901ace0e646770614cfcc340d504da)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27080320508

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
<pre>machine: must succeed: su - alice -c &#x27;DISPLAY=:0 xdotool mousemove --sync 975 745 click 1&#x27;
machine # [  354.389992] systemd[1]: Started Hostname Service.
machine # [  354.745544] su[2255]: Successful su for alice by root
machine # [  355.026317] su[2255]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  355.911168] su[2255]: pam_unix(su:session): session closed for user alice
machine: (finished: must succeed: su - alice -c &#x27;DISPLAY=:0 xdotool mousemove --sync 975 745 click 1&#x27;, in 2.30 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 2.35 seconds)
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
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.19 seconds)</pre>
