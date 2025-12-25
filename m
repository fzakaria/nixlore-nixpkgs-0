From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.13 -> 1.12.14
Date: Thu, 25 Dec 2025 11:40:00 +0000
Message-ID: <474072.c3691354244@nixpkgs.nixlore.dev>
In-Reply-To: <474072@nixpkgs.nixlore.dev>
References: <474072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474072#issuecomment-3691354244
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474072 -p sing-box -p nixosTests.sing-box`
Commit: [`ed88914680c68fac4c219bb20a5c298eb1950eb3`](https://github.com/NixOS/nixpkgs/commit/ed88914680c68fac4c219bb20a5c298eb1950eb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed88914680c68fac4c219bb20a5c298eb1950eb3..pull/474072/head))
Merge: [`717bc19e7f24196da5134f603f8ce0c48b0798af`](https://github.com/NixOS/nixpkgs/commit/717bc19e7f24196da5134f603f8ce0c48b0798af)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20504336557

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>tun # [   11.833388] AES CTR mode by8 optimization enabled
!!! Test &quot;tun&quot; failed with error: &quot;unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 23, in &lt;module&gt;
!!!     tun.wait_for_unit(&quot;sys-devices-virtual-net-tun0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 42)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 77)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.02 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sing-box
