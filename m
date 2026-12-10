From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] forgejo: 17.0.2 -> 17.0.3, forgejo-lts: 15.0.12 -> 15.0.13
Date: Thu, 10 Dec 2026 17:10:12 +0000
Message-ID: <600409.c7594044216@nixpkgs.nixlore.dev>
In-Reply-To: <600409@nixpkgs.nixlore.dev>
References: <600409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600409#issuecomment-7594044216
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600409 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `9125ab6bcb74a7f5113296f19e090f16ba33250d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- forgejo.tests.sqlite3

  ✅ 5 tests built:

- forgejo.tests.mysql
- forgejo-lts.tests.postgres
- forgejo-lts.tests.mysql
- forgejo-lts.tests.sqlite3
- forgejo.tests.postgres

  ✅ 2 packages built:

- forgejo-lts
- forgejo

---

forgejo.tests.sqlite3
<pre>[44.58s] server: output: setting up /etc...

[44.59s] !!! Test &quot;Testing backup service&quot; failed with error: &quot;command `/nix/store/wzij0xg60jnfy6m2pskj9d218jn22c0b-nixos-system-server-test/specialisation/dump/bin/switch-to-configuration test` failed (exit code 4)&quot;
[44.59s] !!! Traceback (most recent call last):
[44.59s] !!!   File &quot;&lt;string&gt;&quot;, line 132, in &lt;module&gt;
[44.59s] !!!     server.succeed(&quot;/nix/store/wzij0xg60jnfy6m2pskj9d218jn22c0b-nixos-system-server-test/specialisation/dump/bin/switch-to-configuration test&quot;)
[44.59s] !!!
[44.59s] !!! RequestedAssertionFailed: command `/nix/store/wzij0xg60jnfy6m2pskj9d218jn22c0b-nixos-system-server-test/specialisation/dump/bin/switch-to-configuration test` failed (exit code 4)
[44.59s] cleanup
[44.59s] kill QemuMachine (pid 47)
client # qemu-system-x86_64: terminating on signal 15 from pid 47 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
client # [2026-12-10T17:09:22Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-10T17:09:22Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-10T17:09:22Z INFO  virtiofsd] Client disconnected, shutting down
[44.86s] kill QemuMachine (pid 48)
server # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
server # [2026-12-10T17:09:22Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-12-10T17:09:22Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-12-10T17:09:22Z INFO  virtiofsd] Client disconnected, shutting down
[45.43s] (finished: cleanup, in 0.83 seconds)</pre>
