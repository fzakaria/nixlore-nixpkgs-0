From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.13.5 -> 1.13.7
Date: Sat, 11 Apr 2026 19:26:15 +0000
Message-ID: <509031.c4230040786@nixpkgs.nixlore.dev>
In-Reply-To: <509031@nixpkgs.nixlore.dev>
References: <509031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509031#issuecomment-4230040786
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509031 -p sing-box -p nixosTests.sing-box`
Commit: [`78348963a7f9f79d36369fe6968d4307c592d93b`](https://github.com/NixOS/nixpkgs/commit/78348963a7f9f79d36369fe6968d4307c592d93b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78348963a7f9f79d36369fe6968d4307c592d93b..pull/509031/head))
Merge: [`99a4cd78dffd4ca899c04c48435a24c0bcdd96f5`](https://github.com/NixOS/nixpkgs/commit/99a4cd78dffd4ca899c04c48435a24c0bcdd96f5)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/24287284300

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 30, in &lt;module&gt;
!!!     test_curl(tun)
!!!   File &quot;&lt;string&gt;&quot;, line 13, in test_curl
!!!     machine.succeed(f&quot;curl --fail --max-time 10 --http2 https://acme.test {extra_args}&quot;)
!!!
!!! RequestedAssertionFailed: command `curl --fail --max-time 10 --http2 https://acme.test ` failed (exit code 35)
cleanup
kill QemuMachine (pid 38)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 10)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill QemuMachine (pid 72)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
vde_switch: EOF on stdin, cleaning up and exiting
(finished: cleanup, in 0.02 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box
