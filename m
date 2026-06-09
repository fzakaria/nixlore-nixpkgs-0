From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: fix pnpm EROFS error
Date: Tue, 09 Jun 2026 08:11:20 +0000
Message-ID: <529787.c4657657279@nixpkgs.nixlore.dev>
In-Reply-To: <529787@nixpkgs.nixlore.dev>
References: <529787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529787#issuecomment-4657657279
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529787 -a misskey.passthru.tests`
Commit: [`31a73caf2f637a780c7cd2e84fe8bc83b02644d2`](https://github.com/NixOS/nixpkgs/commit/31a73caf2f637a780c7cd2e84fe8bc83b02644d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31a73caf2f637a780c7cd2e84fe8bc83b02644d2..pull/529787/head))
Merge: [`9361ce0fa9997037d84f22331b36d927fa4bf685`](https://github.com/NixOS/nixpkgs/commit/9361ce0fa9997037d84f22331b36d927fa4bf685)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/27189733929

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
<pre>machine # [ 3437.012722] redis[3606]: Fork CoW for RDB: current 0 MB, peak 0 MB, average 0 MB
machine # [ 3437.042211] redis[1175]: Background saving terminated with success
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine # [ 3542.026692] misskey[3396]: INFO 1	[queue check-expired-mutings]	Checking expired mutings...
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine # [ 3542.148394] misskey[3396]: DONE 1	[queue check-expired-mutings]	All expired mutings checked.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/zflplvz6hf2zw6nxmdk2jjfxv1058c3a-nixos-test-driver-misskey/bin/nixos-test-driver -o $out</pre>
