From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] repath-studio: 0.4.14 -> 0.4.15
Date: Sun, 07 Jun 2026 04:08:39 +0000
Message-ID: <529013.c4641376267@nixpkgs.nixlore.dev>
In-Reply-To: <529013@nixpkgs.nixlore.dev>
References: <529013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529013#issuecomment-4641376267
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529013 -a repath-studio.passthru.tests`
Commit: [`3be819cb2244ed39b4db446b386ea79a3c29a07c`](https://github.com/NixOS/nixpkgs/commit/3be819cb2244ed39b4db446b386ea79a3c29a07c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3be819cb2244ed39b4db446b386ea79a3c29a07c..pull/529013/head))
Merge: [`5680e22fdac2e51c8a8aa227e6a9c2a2ae86c75e`](https://github.com/NixOS/nixpkgs/commit/5680e22fdac2e51c8a8aa227e6a9c2a2ae86c75e)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27082038631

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
machine # [  388.873166] systemd[1]: Started Hostname Service.
machine # [  389.130802] su[2464]: Successful su for alice by root
machine # [  389.326446] su[2464]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [  390.157531] su[2464]: pam_unix(su:session): session closed for user alice
machine: (finished: must succeed: su - alice -c &#x27;DISPLAY=:0 xdotool mousemove --sync 975 745 click 1&#x27;, in 1.98 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 2.40 seconds)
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
(finished: cleanup, in 0.20 seconds)</pre>
