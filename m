From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] victoriametrics: 1.151.0 -> 1.152.0
Date: Tue, 15 Sep 2026 21:57:28 +0000
Message-ID: <563656.c5688647751@nixpkgs.nixlore.dev>
In-Reply-To: <563656@nixpkgs.nixlore.dev>
References: <563656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563656#issuecomment-5688647751
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563656 --additional-package victoriametrics.tests`
Commit: `23abe90e685c9982a6b69a3aebe4df2b243f8666`

---
### `x86_64-linux`

  ✅ 3 tests built:

- victoriametrics.tests.external-promscrape-config
- victoriametrics.tests.remote-write
- victoriametrics.tests.vmalert

  ✅ 2 packages built:

- victoriametrics
- vmagent

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- victoriametrics.tests.external-promscrape-config
- victoriametrics.tests.remote-write

  ✅ 1 test built:

- victoriametrics.tests.vmalert

  ✅ 2 packages built:

- vmagent
- victoriametrics

---

victoriametrics.tests.external-promscrape-config
<pre>node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
node # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/akbq19lqha5w5h9hcchn309znqm94pq0-python3-3.13.15/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/1b4as1bpnij6mqy3zjr4mj00g0db6dls-nixos-test-driver-victoriametrics-external-promscrape-config/bin/nixos-test-driver -o $out</pre>

victoriametrics.tests.remote-write
<pre>node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
node: Guest root shell did not produce any data yet...
node:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
node # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/akbq19lqha5w5h9hcchn309znqm94pq0-python3-3.13.15/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/63r2pkz4kaddqil0syydj22dibzys0qg-nixos-test-driver-victoriametrics-remote-write/bin/nixos-test-driver -o $out</pre>
