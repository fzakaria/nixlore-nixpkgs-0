From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Tue, 14 Apr 2026 04:21:37 +0000
Message-ID: <509812.c4241282142@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812#issuecomment-4241282142
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509812 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`2ea0c2954fce71fc1693388a36d964c33341ca7a`](https://github.com/NixOS/nixpkgs/commit/2ea0c2954fce71fc1693388a36d964c33341ca7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ea0c2954fce71fc1693388a36d964c33341ca7a..pull/509812/head))
Merge: [`2c0b69afa8e210fba266f45d0742271605a8b505`](https://github.com/NixOS/nixpkgs/commit/2c0b69afa8e210fba266f45d0742271605a8b505)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/24380671344

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui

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
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 13)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.03 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

firewalld.tests.firewalld
<pre>open # &lt;body&gt;
open # &lt;p&gt;It works!&lt;/p&gt;
open # &lt;/body&gt;
open # &lt;/html&gt;
!!! Test &quot;incoming connections are blocked&quot; failed with error: &quot;command `curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2` unexpectedly succeeded&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 12, in &lt;module&gt;
!!!     open.fail(&quot;curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2` unexpectedly succeeded
cleanup
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 13)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
