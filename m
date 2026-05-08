From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 22.1 -> 22.3
Date: Fri, 08 May 2026 18:00:19 +0000
Message-ID: <516033.c4408723236@nixpkgs.nixlore.dev>
In-Reply-To: <516033@nixpkgs.nixlore.dev>
References: <516033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516033#issuecomment-4408723236
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516033 --package nixosTests.cjdns`
Commit: `67bf3bcc1ad15029ebedf0988461b6a162da0b0e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.cjdns

---

Error logs: `x86_64-linux`

nixosTests.cjdns
<pre>carol # [  911.623127] systemd[1]: Finished Cleanup of Temporary Directories.
bob # [  919.732989] systemd[1]: Starting Cleanup of Temporary Directories...
bob # [  919.847988] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
bob # [  919.850238] systemd[1]: Finished Cleanup of Temporary Directories.
alice # [  924.583188] systemd[1]: Starting Cleanup of Temporary Directories...
alice # [  924.688844] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
alice # [  924.691182] systemd[1]: Finished Cleanup of Temporary Directories.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 29, in &lt;module&gt;
!!!     alice.wait_until_succeeds(&quot;ping -c 4 {}&quot;.format(bob_ip6))
!!!
!!! RequestedAssertionFailed: action timed out after 905.17 seconds (timeout=900)
cleanup
kill QemuMachine (pid 15)
alice # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
kill QemuMachine (pid 17)
bob # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
kill QemuMachine (pid 16)
carol # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.02 seconds)</pre>
