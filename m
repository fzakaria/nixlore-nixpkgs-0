From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firewalld: 2.4.0 -> 2.4.2 & clean up
Date: Sun, 24 May 2026 15:32:03 +0000
Message-ID: <509812.c4529171249@nixpkgs.nixlore.dev>
In-Reply-To: <509812@nixpkgs.nixlore.dev>
References: <509812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509812#issuecomment-4529171249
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

  :x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

  :white_check_mark: 2 packages built:

- firewalld
- firewalld-gui

---

Error logs: `x86_64-linux`

firewalld.tests.firewall-firewalld
<pre>attacker # &lt;!DOCTYPE HTML PUBLIC &quot;-//W3C//DTD HTML 4.01//EN&quot; &quot;http://www.w3.org/TR/html4/strict.dtd&quot;&g;
attacker # &lt;html&gt;
attacker # &lt;head&gt;
attacker # &lt;title&gt;It works! Apache httpd&lt;/title&gt;
attacker # &lt;/head&gt;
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
attacker # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bi)
kill QemuMachine (pid 15)
walled # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/)
(finished: cleanup, in 0.14 seconds)</pre>

firewalld.tests.firewalld
<pre>open # &lt;html&gt;
open # &lt;head&gt;
open # &lt;title&gt;It works! Apache httpd&lt;/title&gt;
open # &lt;/head&gt;
open # &lt;body&gt;
open # &lt;p&gt;It works!&lt;/p&gt;
open # &lt;/body&gt;
open # &lt;/html&gt;
!!! Test &quot;incoming connections are blocked&quot; failed with error: &quot;command `curl --fail --connect-timeout 2 http://wal;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 12, in &lt;module&gt;
!!!     open.fail(&quot;curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail --connect-timeout 2 http://walled/ &gt;&amp;2` unexpectedly succeeded
cleanup
kill QemuMachine (pid 14)
open # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/py)
kill QemuMachine (pid 15)
walled # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/)
(finished: cleanup, in 0.15 seconds)</pre>
