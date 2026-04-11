From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: don't resolve /run/current-system symlink for --diff
Date: Sat, 11 Apr 2026 21:01:30 +0000
Message-ID: <508786.c4230173427@nixpkgs.nixlore.dev>
In-Reply-To: <508786@nixpkgs.nixlore.dev>
References: <508786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508786#issuecomment-4230173427
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508786`
Commit: `692e94a1cf24eeab2129935c63a5094611389b1b`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 6 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- tests.devShellTools.nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `x86_64-linux`

tests.testers.lycheeLinkCheck.network
<pre>client # * connect to 192.168.1.2 port 80 from 10.0.2.15 port 44294 failed: Network is unreachable
client # * Failed to connect to example port 80 after 30 ms: Could not connect to server
client #
client # * closing connection #0
client # curl: (7) Failed to connect to example port 80 after 30 ms: Could not connect to server
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 9, in &lt;module&gt;
!!!     client.wait_until_succeeds(&quot;&quot;&quot;
!!!
!!! RequestedAssertionFailed: action timed out after 900.49 seconds (timeout=900)
cleanup
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 13)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>
