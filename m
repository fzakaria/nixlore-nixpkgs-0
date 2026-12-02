From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 13.2.2 -> 13.3.0
Date: Wed, 02 Dec 2026 19:33:45 +0000
Message-ID: <596404.c7356369858@nixpkgs.nixlore.dev>
In-Reply-To: <596404@nixpkgs.nixlore.dev>
References: <596404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596404#issuecomment-7356369858
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596404 --additional-package forgejo-runner.passthru.tests`
Commit: `bc43024ad0cb87212b6c1ebca3e8f133fd0551d7`

---
### `x86_64-linux`

  ✅ 2 tests built:

- forgejo-runner.passthru.tests.lts
- forgejo-runner.passthru.tests.latest

  ✅ 1 package built:

- forgejo-runner

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- forgejo-runner.passthru.tests.latest
- forgejo-runner.passthru.tests.lts

  ✅ 1 package built:

- forgejo-runner

---

forgejo-runner.passthru.tests.latest
<pre>[147.96s] server: output: setting up /etc...

[147.96s] !!! Test &quot;Testing forgejo-runner registration and action workflow&quot; failed with error: &quot;command `/nix/store/s5l7al1h42v9phw4lm6387pxv8z0hqr1-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test` failed (exit code 4)&quot;
[147.96s] !!! Traceback (most recent call last):
[147.96s] !!!   File &quot;&lt;string&gt;&quot;, line 124, in &lt;module&gt;
[147.96s] !!!     server.succeed(&quot;/nix/store/s5l7al1h42v9phw4lm6387pxv8z0hqr1-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test&quot;)
[147.96s] !!!
[147.96s] !!! RequestedAssertionFailed: command `/nix/store/s5l7al1h42v9phw4lm6387pxv8z0hqr1-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test` failed (exit code 4)
[147.96s] cleanup
[147.96s] kill QemuMachine (pid 49)
client # qemu-system-aarch64: terminating on signal 15 from pid 49 (/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/bin/python3.14)
client # [2026-12-02T19:10:29Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-02T19:10:29Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-02T19:10:29Z INFO  virtiofsd] Client disconnected, shutting down
[148.00s] kill QemuMachine (pid 50)
server # qemu-system-aarch64: terminating on signal 15 from pid 50 (/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/bin/python3.14)
server # [2026-12-02T19:10:29Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-12-02T19:10:29Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-12-02T19:10:29Z INFO  virtiofsd] Client disconnected, shutting down
[148.05s] (finished: cleanup, in 0.09 seconds)</pre>

forgejo-runner.passthru.tests.lts
<pre>[144.85s] server: output: setting up /etc...

[144.86s] !!! Test &quot;Testing forgejo-runner registration and action workflow&quot; failed with error: &quot;command `/nix/store/0w0a214mndvf1bvynjg5n5x78wal11nd-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test` failed (exit code 4)&quot;
[144.86s] !!! Traceback (most recent call last):
[144.86s] !!!   File &quot;&lt;string&gt;&quot;, line 124, in &lt;module&gt;
[144.86s] !!!     server.succeed(&quot;/nix/store/0w0a214mndvf1bvynjg5n5x78wal11nd-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test&quot;)
[144.86s] !!!
[144.86s] !!! RequestedAssertionFailed: command `/nix/store/0w0a214mndvf1bvynjg5n5x78wal11nd-nixos-system-server-test/specialisation/forgejo-runner/bin/switch-to-configuration test` failed (exit code 4)
[144.86s] cleanup
[144.86s] kill QemuMachine (pid 49)
client # qemu-system-aarch64: terminating on signal 15 from pid 49 (/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/bin/python3.14)
client # [2026-12-02T19:10:25Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-02T19:10:25Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-12-02T19:10:25Z INFO  virtiofsd] Client disconnected, shutting down
[144.90s] kill QemuMachine (pid 50)
server # qemu-system-aarch64: terminating on signal 15 from pid 50 (/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/bin/python3.14)
server # [2026-12-02T19:10:25Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-12-02T19:10:25Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-12-02T19:10:25Z INFO  virtiofsd] Client disconnected, shutting down
[144.96s] (finished: cleanup, in 0.10 seconds)</pre>
