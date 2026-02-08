From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: 2.1.0 -> 3.0.0
Date: Sun, 08 Feb 2026 23:19:29 +0000
Message-ID: <488515.c3868545668@nixpkgs.nixlore.dev>
In-Reply-To: <488515@nixpkgs.nixlore.dev>
References: <488515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488515#issuecomment-3868545668
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488515 --package harmonia.tests`
Commit: `6f38c85c90f6b916706560de53c79535ffd9fcc4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- harmonia.tests.harmonia

---
### `aarch64-linux`

  :x: 1 package failed to build:

- harmonia.tests.harmonia

---

Error logs: `x86_64-linux`

harmonia.tests.harmonia
<pre>harmonia # [    9.902717] dhcpcd[771]: eth0: soliciting an IPv6 router
harmonia # [    9.904787] dhcpcd[771]: eth0: Router Advertisement from fe80::2
qemu-system-x86_64:harmonia # [    9.906226] dhcpcd[771]: eth0: adding address fec0::5054:ff:fe12:3456/64
 terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
harmonia # [    9.907648] dhcpcd[771]: eth0: adding route to fec0::/64
harmonia # [    9.908863] dhcpcd[771]: eth0: adding default route via fe80::2
harmonia # [   12.924663] dhcpcd[771]: eth0: leased 10.0.2.15 for 86400 seconds
harmonia # [   12.925859] dhcpcd[771]: eth0: adding route to 10.0.2.0/24
harmonia # [   12.926836] dhcpcd[771]: eth0: adding default route via 10.0.2.2
harmonia # [   12.975133] systemd[1]: Started DHCP Client.
harmonia # [   12.977855] systemd[1]: Reached target Multi-User System.
harmonia # [   12.978933] systemd[1]: Startup finished in 3.813s (kernel) + 9.163s (userspace) = 12.977s.
vde_switch: EOF data port: Interrupted system call
kill machine (pid 32)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.01 seconds)</pre>

---

Error logs: `aarch64-linux`

harmonia.tests.harmonia
<pre>harmonia # [    7.756289] dhcpcd[732]: eth0: probing address 10.0.2.15/24
harmonia # [    8.098314] systemd[1]: harmonia.service: Scheduled restart job, restart counter is at 5.
harmonia # [    8.100730] systemd[1]: harmonia.service: Start request repeated too quickly.
harmonia # [    8.102764] systemd[1]: harmonia.service: Failed with result &#x27;exit-code&#x27;.
harmonia # [    8.104795] systemd[1]: Failed to start harmonia binary cache service.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     harmonia.wait_for_unit(&quot;harmonia.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;harmonia.service&quot; reached state &quot;failed&quot;
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 31)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/ygzfhw5nxrn7qqfqmz2s9p6cikcjqqkh-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>
