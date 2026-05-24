From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Sun, 24 May 2026 16:04:47 +0000
Message-ID: <509812.c4529265921@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812#issuecomment-4529265921
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509812 --package firewalld.tests --package firewalld --package firewalld-gui`
Commit: `54982a77f13729239a6576a02b4d8d8082d038c5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- firewalld.tests.firewall-firewalld

  :white_check_mark: 3 packages built:

- firewalld
- firewalld-gui
- firewalld.tests.firewalld

---

Error logs: `x86_64-linux`

firewalld.tests.firewall-firewalld
<pre>attacker # &lt;/head&gt;
attacker # &lt;body&gt;
attacker # &lt;p&gt;It works!&lt;/p&gt;
attacker # &lt;/body&gt;
attacker # &lt;/html&gt;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 11, in &lt;module&gt;
!!!     attacker.fail(&quot;curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2` unexpectedly succeeded
cleanup
kill QemuMachine (pid 14)
attacker # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
walled # [    9.088632] dhcpcd[1032]: eth0: soliciting a DHCP lease
walled # [    9.193692] NET: Registered PF_PACKET protocol family
walled # [    9.099272] dhcpcd[1032]: eth0: offered 10.0.2.15 from 10.0.2.2
walled # [    9.101123] dhcpcd[1032]: eth0: probing address 10.0.2.15/24
kill QemuMachine (pid 15)
walled # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.15 seconds)</pre>
