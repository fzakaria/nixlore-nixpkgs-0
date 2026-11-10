From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nix-remote-build: init
Date: Tue, 10 Nov 2026 20:29:55 +0000
Message-ID: <560886.c6778490699@nixpkgs.nixlore.dev>
In-Reply-To: <560886@nixpkgs.nixlore.dev>
References: <560886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560886#issuecomment-6778490699
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560886 --package nixosTests.nix-remote-build`
Commit: `abfeb77c64f502e732c64c399bda9b3d21daae7b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.nix-remote-build

---

Error logs: `x86_64-linux`

nixosTests.nix-remote-build
<pre>[18.26s] client: output: bash: line 1: nix-build: command not found

[18.26s] !!! Test &quot;Builds are delegated to the remote builder&quot; failed with error: &quot;command `nix-build -o /root/result /nix/store/h8vyzqv807ln1j4z5si4d18np4wx7v43-remote-build-test.nix 2&gt;&amp;1` failed (exit code 127)&quot;
[18.26s] !!! Traceback (most recent call last):
[18.26s] !!!   File &quot;&lt;string&gt;&quot;, line 14, in &lt;module&gt;
[18.26s] !!!     out = client.succeed(
[18.26s] !!!
[18.26s] !!! RequestedAssertionFailed: command `nix-build -o /root/result /nix/store/h8vyzqv807ln1j4z5si4d18np4wx7v43-remote-build-test.nix 2&gt;&amp;1` failed (exit code 127)
[18.26s] cleanup
[18.26s] kill QemuMachine (pid 47)
builder # qemu-system-x86_64: terminating on signal 15 from pid 47 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
builder # [2026-11-10T20:24:28Z INFO  virtiofsd] Client disconnected, shutting down
builder # [2026-11-10T20:24:28Z INFO  virtiofsd] Client disconnected, shutting down
builder # [2026-11-10T20:24:28Z INFO  virtiofsd] Client disconnected, shutting down
[18.33s] kill QemuMachine (pid 48)
client # qemu-system-x86_64: terminating on signal 15 from pid 48 (/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14)
client # [2026-11-10T20:24:28Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-11-10T20:24:28Z INFO  virtiofsd] Client disconnected, shutting down
client # [2026-11-10T20:24:28Z INFO  virtiofsd] Client disconnected, shutting down
[18.41s] (finished: cleanup, in 0.14 seconds)</pre>
