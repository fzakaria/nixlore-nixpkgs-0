From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] jellyfin: miscellaneous security fixes from 12.0
Date: Sat, 12 Sep 2026 21:16:24 +0000
Message-ID: <562686.c5648742632@nixpkgs.nixlore.dev>
In-Reply-To: <562686@nixpkgs.nixlore.dev>
References: <562686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562686#issuecomment-5648742632
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562686 --additional-package jellyfin.tests`
Commit: `599cbfe8ccdc7029962c8f4ab613fed8774b4481`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- jellyfin.tests.smoke-test

  :white_check_mark: 1 package built:

- jellyfin

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- jellyfin.tests.smoke-test

  :white_check_mark: 1 package built:

- jellyfin

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- jellyfin.tests.smoke-test

  :white_check_mark: 1 package built:

- jellyfin

---

jellyfin.tests.smoke-test
<pre>machine: must succeed: mktemp -d -p /var/lib/jellyfin
machine: (finished: must succeed: mktemp -d -p /var/lib/jellyfin, in 0.03 seconds)
machine: must succeed: chmod 755 &#x27;/var/lib/jellyfin/tmp.SzY6pPGBq1&#x27;
machine: (finished: must succeed: chmod 755 &#x27;/var/lib/jellyfin/tmp.SzY6pPGBq1&#x27;, in 0.02 seconds)
machine: must succeed: ffmpeg -f lavfi -i testsrc2=duration=5 &#x27;/var/lib/jellyfin/tmp.SzY6pPGBq1/Big Buck Bunny (2008) [1080p].mkv&#x27;
machine # bash: line 1: /run/current-system/sw/bin/ffmpeg: cannot execute binary file: Exec format error
machine: output:
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 141, in &lt;module&gt;
!!!     machine.succeed(f&quot;ffmpeg -f lavfi -i testsrc2=duration=5 &#x27;{videofile}&#x27;&quot;)
!!!
!!! RequestedAssertionFailed: command `ffmpeg -f lavfi -i testsrc2=duration=5 &#x27;/var/lib/jellyfin/tmp.SzY6pPGBq1/Big Buck Bunny (2008) [1080p].mkv&#x27;` failed (exit code 126)
cleanup
kill QemuMachine (pid 76390)
machine # qemu-system-aarch64: terminating on signal 15 from pid 76384 (&lt;unknown process&gt;)
kill QemuMachine (pid 76545)
machineWithForceConfig # qemu-system-aarch64: terminating on signal 15 from pid 76384 (&lt;unknown process&gt;)
kill QemuMachine (pid 76493)
machineWithTranscoding # qemu-system-aarch64: terminating on signal 15 from pid 76384 (&lt;unknown process&gt;)
(finished: cleanup, in 0.03 seconds)</pre>
