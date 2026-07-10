From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-nixos-26.05] openssh{_gssapi}: 10.3p1 -> 10.4p1
Date: Fri, 10 Jul 2026 02:05:05 +0000
Message-ID: <539933.c4931300849@nixpkgs.nixlore.dev>
In-Reply-To: <539933@nixpkgs.nixlore.dev>
References: <539933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539933#issuecomment-4931300849
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539933 --package openssh_gssapi.tests --package openssh --package openssh_gssapi --package openssh.tests`
Commit: `716b19304e9252a7857acca3ec73d4ad8bde65a9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openssh_gssapi.tests.nixosTest

  :white_check_mark: 8 packages built:

- openssh
- openssh.tests.borgbackup-integration
- openssh.tests.initrd-network-openssh
- openssh.tests.nixosTest
- openssh.tests.openssh
- openssh_gssapi
- openssh_gssapi.tests.borgbackup-integration
- openssh_gssapi.tests.openssh

---

openssh_gssapi.tests.nixosTest
<pre>server-match-rule # [  102.973410] systemd[1]: sshd-keygen.service: Deactivated successfully.
server-match-rule # [  102.977451] systemd[1]: Finished SSH Host Keys Generation.
server-match-rule # [  102.980777] systemd[1]: sshd-keygen.service: Consumed 1.025s CPU time over 6.338s wall clock time, 2.9M memory peak.
server-match-rule # [  102.996421] systemd[1]: Starting SSH Daemon...
server-match-rule # [  104.656721] bochs-drm 0000:00:02.0: vgaarb: deactivate vga console
kill QemuMachine (pid 42)
server-match-rule # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 44)
server-no-openssl # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 47)
server-no-pam # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 51)
server-no-sshd-with-key # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 53)
server-null-algorithms # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 56)
server-null-pam # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
kill QemuMachine (pid 62)
server-sftp # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13)
(finished: cleanup, in 2.70 seconds)</pre>
