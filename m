From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] sing-box: 1.12.14 -> 1.12.15
Date: Thu, 08 Jan 2026 07:42:00 +0000
Message-ID: <477875.c3722516740@nixpkgs.nixlore.dev>
In-Reply-To: <477875@nixpkgs.nixlore.dev>
References: <477875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477875#issuecomment-3722516740
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477875 -p sing-box -p nixosTests.sing-box`
Commit: [`20f7bad3058813812e09368b6db1050862b426a8`](https://github.com/NixOS/nixpkgs/commit/20f7bad3058813812e09368b6db1050862b426a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20f7bad3058813812e09368b6db1050862b426a8..pull/477875/head))
Merge: [`b47732983122ef34becaa26d7aecc2b83b4131e0`](https://github.com/NixOS/nixpkgs/commit/b47732983122ef34becaa26d7aecc2b83b4131e0)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20809037153

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>tun # [   12.103335] input: QEMU Virtio Keyboard as /devices/pci0000:00/0000:00:0a.0/virtio7/input/input4
tun # [   12.161606] cryptd: max_cpu_qlen set to 1000
tun # [   12.188702] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input6
tun # [   12.192594] input: VirtualPS/2 VMware VMMouse as /devices/platform/i8042/serio1/input/input5
!!! Test &quot;tun&quot; failed with error: &quot;unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     tun.wait_for_unit(&quot;sys-devices-virtual-net-tun0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 45)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/jj6jldlw37r8yy9kc1smrax9dhnjm2x4-python3-3.13.9/bin/python3.13)
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/jj6jldlw37r8yy9kc1smrax9dhnjm2x4-python3-3.13.9/bin/python3.13)
kill machine (pid 81)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/jj6jldlw37r8yy9kc1smrax9dhnjm2x4-python3-3.13.9/bin/python3.13)
tun # [   11.878148] sing-b
kill vlan (pid 7)
(finished: cleanup, in 0.03 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box
