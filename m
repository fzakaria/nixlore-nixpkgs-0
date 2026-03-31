From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Tue, 31 Mar 2026 03:19:09 +0000
Message-ID: <498942.c4159584131@nixpkgs.nixlore.dev>
In-Reply-To: <498942@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#issuecomment-4159584131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498942 --additional-package shelfmark.tests`
Commit: `80c00cd6aee201b1d1cfa0762f7c80f2d0488075`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- shelfmark.tests.shelfmark

  :white_check_mark: 2 packages built:

- shelfmark
- shelfmark-frontend

---

Error logs: `x86_64-linux`

shelfmark.tests.shelfmark
<pre>machine # [   15.053868] shelfmark[899]: [2026-03-31 03:19:08 +0000] [899] [ERROR] Worker (pid:911) exited with code 3
machine # [   15.055634] shelfmark[899]: [2026-03-31 03:19:08 +0000] [899] [ERROR] Shutting down: Master
machine #
machine # curl: (56) [   15.058166] shelfmark[899]: [2026-03-31 03:19:08 +0000] [899] [ERROR] Reason: Worker failed to boot.
machine # Recv failure: Connection reset by peer
machine: output:
!!! Test &quot;Health endpoint responds&quot; failed with error: &quot;command `curl --fail http://localhost:8084/api/health` failed (exit code 56)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     machine.succeed(&quot;curl --fail http://localhost:8084/api/health&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail http://localhost:8084/api/health` failed (exit code 56)
cleanup
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Caught signal 15, cleaning up and exiting
(finished: cleanup, in 0.00 seconds)</pre>
