From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saunafs: remove unnecessary override
Date: Sun, 25 Jan 2026 17:18:55 +0000
Message-ID: <483686.c3796979499@nixpkgs.nixlore.dev>
In-Reply-To: <483686@nixpkgs.nixlore.dev>
References: <483686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483686#issuecomment-3796979499
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483686 --additional-package nixosTests.saunafs`
Commit: `5899374fd566f54beec98dae8645598db04b5da6`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.saunafs

  :white_check_mark: 3 packages built:

- saunafs
- saunafs.dev
- saunafs.man

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.saunafs

  :white_check_mark: 3 packages built:

- saunafs
- saunafs.dev
- saunafs.man

---

Error logs: `aarch64-linux`

nixosTests.saunafs
<pre>master # [   15.597249] systemd[1]: systemd-coredump@0-1-940_1240-0.service: Deactivated successfully.
master # [   15.599751] systemd[1]: systemd-coredump@0-1-940_1240-0.service: Consumed 295ms CPU time, 149.1M memory peak, 73.3M written to disk.
master # [   15.653658] sfsmaster[948]: 01/25/26 17:16:56.801 [warning] [948:948] : can&#x27;t find process to terminate
master # [   15.654389] sfsmaster[948]: [2026-01-25 17:16:56.801] [warning] can&#x27;t find process to terminate
master # [   15.659844] systemd[1]: sfs-master.service: Deactivated successfully.
master # [   15.661919] systemd[1]: Started sfs-master.service.
master: (finished: must succeed: systemctl restart sfs-master, in 0.63 seconds)
master: waiting for unit sfs-master.service
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     master.wait_for_unit(&quot;sfs-master.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sfs-master.service&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: vde_switch: (finished: cleanup, in 0.01 seconds)
Caught signal 15, cleaning up and exiting</pre>
