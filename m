From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.3 -> 2.7.4
Date: Fri, 10 Apr 2026 18:54:14 +0000
Message-ID: <508687.c4226051113@nixpkgs.nixlore.dev>
In-Reply-To: <508687@nixpkgs.nixlore.dev>
References: <508687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508687#issuecomment-4226051113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508687 --additional-package immich.tests`
Commit: `2507b7a4e092d90aa6a5a0f4d6feae412ae0fc1b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- immich.tests.immich

  :white_check_mark: 5 packages built:

- immich
- immich-cli
- immich-machine-learning
- immich-machine-learning.dist
- immich.tests.immich-vectorchord-reindex

---

Error logs: `x86_64-linux`

immich.tests.immich
<pre>machine # [  466.418861] psql[1462]: ALTER EXTENSION
machine # [  466.431259] psql[1462]: psql:/nix/store/3yva6zffr3nmh2yzh5hgjdal4ahm498l-immich-pgvectors-setup.sql:17: NOTICE:  version &quot;1.1.1&quot; of extension &quot;vchord&quot; is already installed
machine # [  466.442796] psql[1462]: ALTER EXTENSION
machine # [  466.470664] psql[1462]: ALTER SCHEMA
machine # [  467.365898] systemd[1]: Finished PostgreSQL Setup Scripts.
machine # [  467.409767] systemd[1]: Reached target PostgreSQL.
machine # [  467.441769] systemd[1]: Reached target Multi-User System.
machine # [  467.469591] systemd[1]: Startup finished in 1min 20.895s (kernel) + 6min 26.445s (userspace) = 7min 47.341s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 3, in &lt;module&gt;
!!!     machine.wait_for_unit(&quot;immich-server.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;immich-server.service&quot; is inactive and there are no pending jobs
cleanup
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>
