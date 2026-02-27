From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] repath-studio: init at 0.4.12
Date: Fri, 27 Feb 2026 11:37:27 +0000
Message-ID: <494692.c3972465799@nixpkgs.nixlore.dev>
In-Reply-To: <494692@nixpkgs.nixlore.dev>
References: <494692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494692#issuecomment-3972465799
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494692 --package repath-studio --package repath-studio.passthru.tests`
Commit: [`97b45e0eb2e5cd68e8deac7b8cddacc0a960465a`](https://github.com/NixOS/nixpkgs/commit/97b45e0eb2e5cd68e8deac7b8cddacc0a960465a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97b45e0eb2e5cd68e8deac7b8cddacc0a960465a..pull/494692/head))
Merge: [`e9f5dd92bdb3ee9f422245bbf25923fda08bfa91`](https://github.com/NixOS/nixpkgs/commit/e9f5dd92bdb3ee9f422245bbf25923fda08bfa91)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22484193116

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
<pre>machine: (finished: sending key &#x27;ctrl-shift-s&#x27;, in 0.01 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 2.81 seconds)
machine: sending keys &#x27;/tmp/saved.rps\n&#x27;
machine: (finished: sending keys &#x27;/tmp/saved.rps\n&#x27;, in 0.15 seconds)
machine: must succeed: sleep 2
machine: (finished: must succeed: sleep 2, in 2.72 seconds)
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
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/jzdlbnr23z8c05w0ss4ck91cwrgs48x0-python3-3.13.11/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.00 seconds)</pre>
