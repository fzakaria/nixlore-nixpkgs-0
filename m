From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Thu, 09 Apr 2026 05:03:11 +0000
Message-ID: <504510.c4211565429@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#issuecomment-4211565429
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504510`
Commit: [`35c3b96ba86853397b4b5b17b317cc7f85042774`](https://github.com/NixOS/nixpkgs/commit/35c3b96ba86853397b4b5b17b317cc7f85042774) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35c3b96ba86853397b4b5b17b317cc7f85042774..pull/504510/head))
Merge: [`b99b465aaee58afd72930880206a9dea9aca8763`](https://github.com/NixOS/nixpkgs/commit/b99b465aaee58afd72930880206a9dea9aca8763)

Logs: https://github.com/kaynetik/nixpkgs-review-gha/actions/runs/24172812384

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.testers.lycheeLinkCheck.network

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 4 packages built:

- tests.devShellTools.nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `x86_64-linux`

tests.testers.lycheeLinkCheck.network
<pre>client # * connect to 192.168.1.2 port 80 from 10.0.2.15 port 60790 failed: Network is unreachable
client # * Failed to connect to example port 80 after 63 ms: Could not connect to server
client #
client # * closing connection #0
client # curl: (7) Failed to connect to example port 80 after 63 ms: Could not connect to server
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 9, in &lt;module&gt;
!!!     client.wait_until_succeeds(&quot;&quot;&quot;
!!!
!!! RequestedAssertionFailed: action timed out after 901.01 seconds (timeout=900)
cleanup
kill QemuMachine (pid 13)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 12)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: (finished: cleanup, in 0.01 seconds)
Caught signal 15, cleaning up and exiting</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
