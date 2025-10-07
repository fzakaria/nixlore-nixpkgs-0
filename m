From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2025.5.0 -> 2025.9.0
Date: Tue, 07 Oct 2025 10:00:55 +0000
Message-ID: <448577.c3376093064@nixpkgs.nixlore.dev>
In-Reply-To: <448577@nixpkgs.nixlore.dev>
References: <448577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448577#issuecomment-3376093064
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448577 --additional-package nixosTests.vaultwarden`
Commit: `4af05f918e6ca929dbce6d588e722d3045ce2a93`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.vaultwarden.sqlite-backup

  :white_check_mark: 3 tests built:

- nixosTests.vaultwarden.mysql
- nixosTests.vaultwarden.postgresql
- nixosTests.vaultwarden.sqlite

  :white_check_mark: 1 package built:

- bitwarden-cli

---

Error logs: `x86_64-linux`

nixosTests.vaultwarden.sqlite-backup
<pre>server # [   56.763720] systemd[1]: Finished Backup vaultwarden.
(finished: subtest: Run the backup script, in 0.30 seconds)
subtest: Check that backup exists
server: must succeed: [ -d &quot;/srv/backups/vaultwarden&quot; ]
server: (finished: must succeed: [ -d &quot;/srv/backups/vaultwarden&quot; ], in 0.04 seconds)
server: must succeed: [ -f &quot;/srv/backups/vaultwarden/db.sqlite3&quot; ]
server: (finished: must succeed: [ -f &quot;/srv/backups/vaultwarden/db.sqlite3&quot; ], in 0.05 seconds)
server: must succeed: [ -d &quot;/srv/backups/vaultwarden/attachments&quot; ]
server: output:
!!! Test &quot;Check that backup exists&quot; failed with error: &quot;command `[ -d &quot;/srv/backups/vaultwarden/attachments&quot; ]` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 14, in &lt;module&gt;
!!!     server.succeed(&#x27;[ -d &quot;/srv/backups/vaultwarden/attachments&quot; ]&#x27;)
!!!
!!! RequestedAssertionFailed: command `[ -d &quot;/srv/backups/vaultwarden/attachments&quot; ]` failed (exit code 1)
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)</pre>
