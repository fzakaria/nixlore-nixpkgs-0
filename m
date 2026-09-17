From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 16.0.4 -> 16.0.5; forgejo-lts: 15.0.8 -> 15.0.9
Date: Thu, 17 Sep 2026 17:13:55 +0000
Message-ID: <564275.c5718391862@nixpkgs.nixlore.dev>
In-Reply-To: <564275@nixpkgs.nixlore.dev>
References: <564275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564275#issuecomment-5718391862
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564275 --additional-package forgejo-lts.passthru.tests --additional-package forgejo.passthru.tests`
Commit: `0007391c9b6d45e4bb47175e6438e51d1b44040e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- forgejo.passthru.tests.sqlite3

  :white_check_mark: 7 packages built:

- forgejo
- forgejo-lts
- forgejo-lts.passthru.tests.mysql
- forgejo-lts.passthru.tests.postgres
- forgejo-lts.passthru.tests.sqlite3
- forgejo.passthru.tests.mysql
- forgejo.passthru.tests.postgres

---

forgejo.passthru.tests.sqlite3
<pre>server: output: setting up /etc...

!!! Test &quot;Testing forgejo-runner registration and action workflow&quot; failed with error: &quot;command `/nix/store/djpyc7jn9vli1gp9rl4932f306qa1b3x-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test` failed (exit code 4)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 142, in &lt;module&gt;
!!!     server.succeed(&quot;/nix/store/djpyc7jn9vli1gp9rl4932f306qa1b3x-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/djpyc7jn9vli1gp9rl4932f306qa1b3x-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test` failed (exit code 4)
cleanup
kill QemuMachine (pid 50)
client # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
client # [2026-09-17T17:13:07Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-09-17T17:13:07Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-09-17T17:13:07Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 49)
server # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
server # [2026-09-17T17:13:07Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-09-17T17:13:07Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-09-17T17:13:07Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.34 seconds)</pre>
