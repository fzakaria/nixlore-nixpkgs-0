From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vikunja, vikunja-desktop: 2.2.0 -> 2.2.2
Date: Wed, 25 Mar 2026 18:58:33 +0000
Message-ID: <503415.c4129010552@nixpkgs.nixlore.dev>
In-Reply-To: <503415@nixpkgs.nixlore.dev>
References: <503415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503415#issuecomment-4129010552
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503415 --additional-package vikunja.tests`
Commit: `ff54986aa8c335a51aeb93d832bb0c50ce2e576e`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- vikunja
- vikunja-desktop
- vikunja.tests.vikunja

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vikunja.tests.vikunja

  :white_check_mark: 2 packages built:

- vikunja
- vikunja-desktop

---

Error logs: `aarch64-linux`

vikunja.tests.vikunja
<pre>vikunjaSqlite: Guest root shell did not produce any data yet...
vikunjaSqlite:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
vikunjaSqlite: Guest root shell did not produce any data yet...
vikunjaSqlite:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
vikunjaSqlite: Guest root shell did not produce any data yet...
vikunjaSqlite:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
vikunjaSqlite: Guest root shell did not produce any data yet...
vikunjaSqlite:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
vikunjaSqlite: Guest root shell did not produce any data yet...
vikunjaSqlite:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
vikunjaSqlite: Guest root shell did not produce any data yet...
vikunjaSqlite:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 10)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
cleanup
kill QemuMachine (pid 10)
vde_switch: EOF on stdin, cleaning up and exiting
Terminated                 /nix/store/1f4nkpfycqrg9z1idfngx6kzqz51aqwc-nixos-test-driver-vikunja/bin/nixos-test-driver -o $out</pre>
