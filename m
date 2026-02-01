From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.17 -> 1.12.19
Date: Sun, 01 Feb 2026 06:23:59 +0000
Message-ID: <485852.c3830462492@nixpkgs.nixlore.dev>
In-Reply-To: <485852@nixpkgs.nixlore.dev>
References: <485852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485852#issuecomment-3830462492
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485852 -p sing-box -p nixosTests.sing-box`
Commit: [`d6c8128d37efae534fa6f8cf165ffb177d5ca2f0`](https://github.com/NixOS/nixpkgs/commit/d6c8128d37efae534fa6f8cf165ffb177d5ca2f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6c8128d37efae534fa6f8cf165ffb177d5ca2f0..pull/485852/head))
Merge: [`d9b08460a391d99b67621d35e33b97918f0a4806`](https://github.com/NixOS/nixpkgs/commit/d9b08460a391d99b67621d35e33b97918f0a4806)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/21557944445

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>tun # [   11.046477] sing-box[689]: ERROR[0000] network: missing default interface
!!! Test &quot;tun&quot; failed with error: &quot;unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     tun.wait_for_unit(&quot;sys-devices-virtual-net-tun0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 38)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 71)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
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
