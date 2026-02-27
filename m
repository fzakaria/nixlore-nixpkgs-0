From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.22 -> 1.12.23
Date: Fri, 27 Feb 2026 13:41:46 +0000
Message-ID: <494819.c3973027530@nixpkgs.nixlore.dev>
In-Reply-To: <494819@nixpkgs.nixlore.dev>
References: <494819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494819#issuecomment-3973027530
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494819 -p sing-box -p nixosTests.sing-box`
Commit: [`dc7aeff53f0bf8294392a77841f2e4bd53c8d667`](https://github.com/NixOS/nixpkgs/commit/dc7aeff53f0bf8294392a77841f2e4bd53c8d667) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc7aeff53f0bf8294392a77841f2e4bd53c8d667..pull/494819/head))
Merge: [`0634861d008569fd06da1db348819b328bf8a731`](https://github.com/NixOS/nixpkgs/commit/0634861d008569fd06da1db348819b328bf8a731)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22488198334

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>tun # [   10.742206] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
!!! Test &quot;tun&quot; failed with error: &quot;unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     tun.wait_for_unit(&quot;sys-devices-virtual-net-tun0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 37)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 66)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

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
