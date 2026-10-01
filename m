From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ejabberd:_26.07_=E2=86=92_26.09?=
Date: Thu, 01 Oct 2026 16:15:19 +0000
Message-ID: <568271.c5935544040@nixpkgs.nixlore.dev>
In-Reply-To: <568271@nixpkgs.nixlore.dev>
References: <568271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568271#issuecomment-5935544040
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568271 --additional-package nixosTests.movim.ejabberd-h2o --additional-package ejabberd.tests`
Commit: `57ddd2f55adb20e2a54613c7cfb0fbac1ea3123f`

---
### `x86_64-linux`

  ✅ 2 tests built:

- nixosTests.movim.ejabberd-h2o
- ejabberd.tests.ejabberd

  ✅ 1 package built:

- ejabberd

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.movim.ejabberd-h2o

  ✅ 1 test built:

- ejabberd.tests.ejabberd

  ✅ 1 package built:

- ejabberd

---

nixosTests.movim.ejabberd-h2o
<pre>server # [  373.194364] systemd-logind[515]: Watching system buttons on /dev/input/event1 (QEMU QEMU USB Keyboard)
server # [  374.371118] postgresql-setup-start[1467]: CREATE DATABASE
server # [  376.973559] postgresql-setup-start[1510]: CREATE ROLE
server # [  378.667889] postgresql-setup-start[1523]: ALTER DATABASE
server # [  379.052380] systemd[1]: Finished PostgreSQL Setup Scripts.
server # [  379.361944] systemd[1]: Reached target PostgreSQL.
server # [  379.452593] systemd[1]: Reached target Multi-User System.
server # [  379.519012] systemd[1]: Startup finished in 7.041s (kernel) + 27.017s (initrd) + 5min 45.140s (userspace) = 6min 19.199s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     server.wait_for_unit(&quot;phpfpm-movim.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;phpfpm-movim.service&quot; is inactive and there are no pending jobs
cleanup
kill QemuMachine (pid 45)
server # qemu-system-aarch64: terminating on signal 15 from pid 39 (/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/bin/python3.14)
server # [2026-10-01T15:50:34Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-10-01T15:50:34Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-10-01T15:50:34Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.05 seconds)</pre>
