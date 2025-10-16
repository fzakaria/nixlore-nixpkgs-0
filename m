From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.12.9 -> 1.12.10
Date: Thu, 16 Oct 2025 15:06:03 +0000
Message-ID: <452624.c3411368953@nixpkgs.nixlore.dev>
In-Reply-To: <452624@nixpkgs.nixlore.dev>
References: <452624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452624#issuecomment-3411368953
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452624 -p sing-box -p nixosTests.sing-box`
Commit: [`f13458f7b8e1393fa73aacaf9153850b8b95bc3b`](https://github.com/NixOS/nixpkgs/commit/f13458f7b8e1393fa73aacaf9153850b8b95bc3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f13458f7b8e1393fa73aacaf9153850b8b95bc3b..pull/452624/head))
Merge: [`26dace2befab10313a2ffda104bed8fec23b6612`](https://github.com/NixOS/nixpkgs/commit/26dace2befab10313a2ffda104bed8fec23b6612)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/18565372391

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
!!!   File &quot;&lt;string&gt;&quot;, line 45, in &lt;module&gt;
!!!     fakeip.wait_for_unit(&quot;sys-devices-virtual-net-tun0.device&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;sys-devices-virtual-net-tun0.device&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 180)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill machine (pid 41)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill machine (pid 146)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill machine (pid 75)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill machine (pid 110)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.05 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sing-box
