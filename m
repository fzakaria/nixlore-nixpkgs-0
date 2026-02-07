From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] sing-box: 1.12.17 -> 1.12.20
Date: Sat, 07 Feb 2026 16:44:11 +0000
Message-ID: <487998.c3864809553@nixpkgs.nixlore.dev>
In-Reply-To: <487998@nixpkgs.nixlore.dev>
References: <487998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487998#issuecomment-3864809553
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487998 -p sing-box -p nixosTests.sing-box`
Commit: [`f26a21538a063edd83e9940aacea1b66b28114a2`](https://github.com/NixOS/nixpkgs/commit/f26a21538a063edd83e9940aacea1b66b28114a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f26a21538a063edd83e9940aacea1b66b28114a2..pull/487998/head))
Merge: [`183b871b869d865386a3f9f57841a5772175ad1f`](https://github.com/NixOS/nixpkgs/commit/183b871b869d865386a3f9f57841a5772175ad1f)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/21783250574

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>tun # [   11.409202] Console: switching to colour frame buffer device 160x50
tun # [   11.595279] bochs-drm 0000:00:02.0: [drm] fb0: bochs-drmdrmfb frame buffer device
tun: (finished: waiting for unit sing-box.service, in 12.84 seconds)
tun: waiting for unit sys-devices-virtual-net-tun0.device
tun # [   11.566245] sing-box[685]: ERROR[0000] network: missing default interface
!!! Test &quot;tun&quot; failed with error: &quot;unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     tun.wait_for_unit(&quot;sys-devices-virtual-net-tun0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 43)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/f8xmcwbyw8am8ybkdvzsj0ln6mlr559i-python3-3.13.11/bin/python3.13)
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/f8xmcwbyw8am8ybkdvzsj0ln6mlr559i-python3-3.13.11/bin/python3.13)
kill machine (pid 79)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/f8xmcwbyw8am8ybkdvzsj0ln6mlr559i-python3-3.13.11/bin/python3.13)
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
