From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: add nixos test
Date: Fri, 27 Feb 2026 09:51:18 +0000
Message-ID: <494608.c3971899588@nixpkgs.nixlore.dev>
In-Reply-To: <494608@nixpkgs.nixlore.dev>
References: <494608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494608#issuecomment-3971899588
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494608 --package repath-studio --package repath-studio.passthru.tests`
Commit: [`093d78df58f5cae2df05c07df17d3acfd3a48e05`](https://github.com/NixOS/nixpkgs/commit/093d78df58f5cae2df05c07df17d3acfd3a48e05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/093d78df58f5cae2df05c07df17d3acfd3a48e05..pull/494608/head))
Merge: [`86e81a1f3d52cd5d8f37fc1df7b7d581aaacb03e`](https://github.com/NixOS/nixpkgs/commit/86e81a1f3d52cd5d8f37fc1df7b7d581aaacb03e)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22480931238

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
<pre>machine: (finished: must succeed: sleep 2, in 3.01 seconds)
machine: sending keys &#x27;/tmp/saved.rps\n&#x27;
machine: (finished: sending keys &#x27;/tmp/saved.rps\n&#x27;, in 0.15 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 3.13 seconds)
machine: must succeed: cat /tmp/saved.rps
machine # cat: /tmp/saved.rps: No such file or directory
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 16, in &lt;module&gt;
!!!     print(machine.succeed(&quot;cat /tmp/saved.rps&quot;))
!!!
!!! RequestedAssertionFailed: command `cat /tmp/saved.rps` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>
