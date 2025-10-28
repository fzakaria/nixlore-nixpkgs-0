From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.11 -> 1.12.12
Date: Tue, 28 Oct 2025 04:35:23 +0000
Message-ID: <456369.c3454509680@nixpkgs.nixlore.dev>
In-Reply-To: <456369@nixpkgs.nixlore.dev>
References: <456369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456369#issuecomment-3454509680
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456369 -p sing-box -p nixosTests.sing-box`
Commit: [`f35f43fa6949292428661b8b7f11f6b6abd0111c`](https://github.com/NixOS/nixpkgs/commit/f35f43fa6949292428661b8b7f11f6b6abd0111c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f35f43fa6949292428661b8b7f11f6b6abd0111c..pull/456369/head))
Merge: [`c4449821a4095d0c91e4e03f5e96b5ee8575a7a5`](https://github.com/NixOS/nixpkgs/commit/c4449821a4095d0c91e4e03f5e96b5ee8575a7a5)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/18864019161

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---

Error logs: `x86_64-linux`

nixosTests.sing-box
<pre>wireguard: waiting for unit sys-devices-virtual-net-wg0.device
wireguard # [   11.973363] cryptd: max_cpu_qlen set to 1000
wireguard # [   12.096225] AES CTR mode by8 optimization enabled
!!! Test &quot;wireguard&quot; failed with error: &quot;unit &quot;sys-devices-virtual-net-wg0.device&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 35, in &lt;module&gt;
!!!     wireguard.wait_for_unit(&quot;sys-devices-virtual-net-wg0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-wg0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 45)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill machine (pid 79)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill machine (pid 116)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.04 seconds)</pre>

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
