From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Wed, 20 May 2026 19:39:05 +0000
Message-ID: <522341.c4501980864@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4501980864
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522341 -p nixosTests.systemd-xdg-autostart`
Commit: [`027ae00796f6417af5ee881cdd5ee6bef7dcff37`](https://github.com/NixOS/nixpkgs/commit/027ae00796f6417af5ee881cdd5ee6bef7dcff37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/027ae00796f6417af5ee881cdd5ee6bef7dcff37..pull/522341/head))
Merge: [`cd5e988d91430ce7f7b49da0950c0670844d0794`](https://github.com/NixOS/nixpkgs/commit/cd5e988d91430ce7f7b49da0950c0670844d0794)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/26185397849

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.systemd-xdg-autostart

---

nixosTests.systemd-xdg-autostart
<pre>machine # [   19.638457] systemd[1]: Started DHCP Client.
machine # [   19.643241] systemd[1]: Reached target Multi-User System.
machine # [   19.645319] systemd[1]: Startup finished in 1.166s (kernel) + 4.377s (initrd) + 14.098s (userspace) = 19.642s.
machine: (finished: waiting for unit multi-user.target, in 21.34 seconds)
machine # [   20.295621] su[1326]: Successful su for alice by root
machine # [   20.311874] su[1326]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # [   20.365571] systemd[1099]: Reached target Run XDG autostart files.
machine # [   20.369787] systemd[1099]: Reached target Current graphical user session.
machine # [   20.371495] systemd[1099]: Reached target Startup of XDG autostart applications.
machine # [   20.375901] su[1326]: pam_unix(su:session): session closed for user alice
machine: waiting for file &#x27;/tmp/test-ran-successfully&#x27;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 6, in &lt;module&gt;
!!!     machine.wait_for_file(&quot;/tmp/test-ran-successfully&quot;, timeout=60)
!!!
!!! RequestedAssertionFailed: action timed out after 60.94 seconds (timeout=60)
cleanup
kill QemuMachine (pid 13)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 0.07 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.systemd-xdg-autostart
