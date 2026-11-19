From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maddy: 0.9.7 -> 0.9.8
Date: Thu, 19 Nov 2026 21:35:10 +0000
Message-ID: <590587.c7022857632@nixpkgs.nixlore.dev>
In-Reply-To: <590587@nixpkgs.nixlore.dev>
References: <590587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590587#issuecomment-7022857632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590587 --additional-package maddy.tests`
Commit: `33b1f9158fb846ce00bfff3be44983e87aa6a14c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- maddy.tests.nixos.unencrypted

  ✅ 1 test built:

- maddy.tests.nixos.tls

  ✅ 1 package built:

- maddy

---

maddy.tests.nixos.unencrypted
<pre>client # [   12.495801] dhcpcd[640]: dhcpcd-10.3.2 starting
client # [   12.503465] dhcpcd[693]: dev: loaded udev
[15.44s] client: output:
[15.44s] !!! Traceback (most recent call last):
[15.44s] !!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
[15.44s] !!!     client.succeed(&quot;send-testmail&quot;)
[15.44s] !!!
[15.44s] !!! RequestedAssertionFailed: command `send-testmail` failed (exit code 1)
[15.44s] cleanup
[15.44s] kill QemuMachine (pid 48)
client # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
client # [2026-11-19T21:35:09Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-11-19T21:35:09Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-11-19T21:35:09Z INFO  virtiofsd] Client disconnected, shutting down
[15.87s] kill QemuMachine (pid 50)
server # qemu-system-x86_64: terminating on signal 15 from pid 50 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
server # [2026-11-19T21:35:09Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-11-19T21:35:09Z INFO  virtiofsd] Client disconnected, shutting down
server # [2026-11-19T21:35:09Z INFO  virtiofsd] Client disconnected, shutting down
[16.34s] (finished: cleanup, in 0.90 seconds)</pre>
