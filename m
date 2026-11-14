From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] gotenberg: 8.34.0 -> 8.40.0
Date: Sat, 14 Nov 2026 21:34:44 +0000
Message-ID: <587767.c6884545700@nixpkgs.nixlore.dev>
In-Reply-To: <587767@nixpkgs.nixlore.dev>
References: <587767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587767#issuecomment-6884545700
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587767 --additional-package gotenberg.tests`
Commit: `f3f43df374904d007ee38b8170c32edc9a65f7fd`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- gotenberg.tests.gotenberg

  ✅ 1 package built:

- gotenberg

---

gotenberg.tests.gotenberg
<pre>machine # [   43.074881] dhcpcd[703]: eth0: adding route to 10.0.2.0/24
machine # [   43.078273] dhcpcd[703]: eth0: adding default route via 10.0.2.2
machine # [   44.246724] systemd[1]: Started DHCP Client.
machine # [   44.258736] systemd[1]: Reached target Multi-User System.
machine # [   44.263633] systemd[1]: Startup finished in 1.223s (kernel) + 10.048s (initrd) + 32.991s (userspace) = 44.263s.
machine # [   58.346718] gotenberg[734]: [FATAL] starting api: waiting for modules readiness: context done while waiting for LibreOffice to be ready: context deadline exceeded
machine # [   58.396226] systemd[1]: gotenberg.service: Main process exited, code=exited, status=1/FAILURE
machine # [   58.819867] systemd[1]: gotenberg.service: Failed with result &#x27;exit-code&#x27;.
machine # [   58.844832] systemd[1]: gotenberg.service: Consumed 4.062s CPU time over 22.906s wall clock time, 372.4M memory peak.
machine # [  228.654969] hrtimer: interrupt took 2279619 ns
machine # [  936.352157] systemd[1]: Starting Cleanup of Temporary Directories...
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     machine.wait_for_open_port(3000)
!!!
!!! RequestedAssertionFailed: action timed out after 900.39 seconds (timeout=900)
cleanup
kill QemuMachine (pid 15)
machine # qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/kp6p38x6zb21n7gdlnp9nsm2aagq7sg2-python3-3.13.17/bin/python3.13)
(finished: cleanup, in 0.48 seconds)</pre>
