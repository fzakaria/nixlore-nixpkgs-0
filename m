From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ax25/mheard: init
Date: Thu, 18 Sep 2025 03:56:37 +0000
Message-ID: <440454.c3305330551@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454#issuecomment-3305330551
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440454 --package nixosTests.ax25`
Commit: `4610209877c5091be1f43fc55c6c68bb34b40025`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.ax25

---

Error logs: `aarch64-linux`

nixosTests.ax25
<pre>node1: (finished: waiting for unit axlisten.service, in 0.20 seconds)
node1: must fail: journalctl -o cat -u axlisten.service | grep -i &quot;no AX.25 port data configured&quot;
node1 # [   20.520503] systemd[1]: Finished Virtual Console Setup.
node1 # [   20.653233] dhcpcd[728]: eth0: soliciting an IPv6 router
node1 # [   20.655007] dhcpcd[728]: eth0: Router Advertisement from fe80::2
node1 # [   20.657268] dhcpcd[728]: eth0: adding address fec0::5054:ff:fe12:3456/64
node1 # [   20.658290] dhcpcd[728]: eth0: adding route to fec0::/64
node1 # [   20.659146] dhcpcd[728]: eth0: adding default route via fe80::2
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 34, in &lt;module&gt;
!!!     wait_for_machine(node1)
!!!   File &quot;&lt;string&gt;&quot;, line 5, in wait_for_machine
!!!     m.fail(&quot;journalctl -o cat -u axlisten.service | grep -i \&quot;no AX.25 port data configured\&quot;&quot;)
!!!
!!! RequestedAssertionFailed: command `journalctl -o cat -u axlisten.service | grep -i &quot;no AX.25 port data configured&quot;` unexpectedly succeeded
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.05 seconds)</pre>
