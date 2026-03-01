From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.sing-box: use tun inbound for wireguard
Date: Sun, 01 Mar 2026 05:14:52 +0000
Message-ID: <495428.c3979129097@nixpkgs.nixlore.dev>
In-Reply-To: <495428@nixpkgs.nixlore.dev>
References: <495428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495428#issuecomment-3979129097
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495428 -p nixosTests.sing-box`
Commit: [`e94a0b005115b0dba97fdaefbd880117f35f3834`](https://github.com/NixOS/nixpkgs/commit/e94a0b005115b0dba97fdaefbd880117f35f3834) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e94a0b005115b0dba97fdaefbd880117f35f3834..pull/495428/head))
Merge: [`077225341d0ce506cb5f16745c12b7a9ebd15917`](https://github.com/NixOS/nixpkgs/commit/077225341d0ce506cb5f16745c12b7a9ebd15917)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/22536497247

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 125)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 36)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 64)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 92)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 7)
(finished: cleanup, in 0.03 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>
