From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] misskey: 2025.12.2 -> 2026.5.4
Date: Tue, 09 Jun 2026 08:14:45 +0000
Message-ID: <529788.c4657693064@nixpkgs.nixlore.dev>
In-Reply-To: <529788@nixpkgs.nixlore.dev>
References: <529788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529788#issuecomment-4657693064
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529788 -a misskey.passthru.tests`
Commit: [`ffb7ed7e8dd4bc72a30d0dcfbe9de3d08c08f811`](https://github.com/NixOS/nixpkgs/commit/ffb7ed7e8dd4bc72a30d0dcfbe9de3d08c08f811) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffb7ed7e8dd4bc72a30d0dcfbe9de3d08c08f811..pull/529788/head))
Merge: [`530f3cc531a37fcd6bdc71eeae0dcd5b1b77a6e1`](https://github.com/NixOS/nixpkgs/commit/530f3cc531a37fcd6bdc71eeae0dcd5b1b77a6e1)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27189743714

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- misskey
- misskey.passthru.tests.misskey

---
### `aarch64-linux`

  :x: 1 package failed to build:

- misskey.passthru.tests.misskey

  :white_check_mark: 1 package built:

- misskey

---

Error logs: `aarch64-linux`

misskey.passthru.tests.misskey
<pre>machine # [ 3441.049651] redis[3980]: BGSAVE done, 56 keys saved, 0 keys skipped, 15859 bytes written.
machine # [ 3441.061619] redis[3980]: DB saved on disk
machine # [ 3441.072590] redis[3980]: Fork CoW for RDB: current 0 MB, peak 0 MB, average 0 MB
machine # [ 3441.099182] redis[1175]: Background saving terminated with success
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/yc9qpbljkppa5fda6vydzfnz3hbrpbfq-nixos-test-driver-misskey/bin/nixos-test-driver -o $out</pre>
