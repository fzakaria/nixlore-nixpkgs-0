From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: refactor into one derivation, 1.0.33.0 -> 1.0.35.0
Date: Fri, 10 Jul 2026 04:59:32 +0000
Message-ID: <540204.c4932142496@nixpkgs.nixlore.dev>
In-Reply-To: <540204@nixpkgs.nixlore.dev>
References: <540204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540204#issuecomment-4932142496
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540204 --additional-package immichframe.tests`
Commit: `8cc87fe7a23214459320c507989048d90b4d3f36`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- immichframe.tests.immichframe

  :white_check_mark: 1 package built:

- immichframe

---

immichframe.tests.immichframe
<pre>machine: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;
machine: (finished: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;, in 0.07 seconds)
machine: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;
machine: (finished: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;, in 0.06 seconds)
machine: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;
machine: (finished: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;, in 0.06 seconds)
machine: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;
machine: (finished: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;, in 0.07 seconds)
machine: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;
machine: (finished: must succeed: xwininfo -root -tree | sed &#x27;s/.*0x[0-9a-f]* \&quot;\([^\&quot;]*\)\&quot;.*/\1/; t; d&#x27;, in 0.09 seconds)
machine: Last chance to match immichFrame on the window list, which currently contains: Firefox, IceDock, IceTopWin, Frame, Container, Problem loading page — Mozilla Firefox, Frame, topSide, Container, localhost:8002, TitleBar, Minimize, Maximize, Close, SysMenu, IceBottom, IceWM 4.0.0 (Linux/x86_64)
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 73, in &lt;module&gt;
!!!     machine.wait_for_window(&quot;immichFrame&quot;)
!!!
!!! RequestedAssertionFailed: action timed out after 900.95 seconds (timeout=900)
cleanup
kill QemuMachine (pid 47)
machine # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/bin/python3.14)
(finished: cleanup, in 0.76 seconds)</pre>
