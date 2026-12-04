From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] _0wm-{client,server}: init
Date: Fri, 04 Dec 2026 15:59:44 +0000
Message-ID: <592528.c7416729576@nixpkgs.nixlore.dev>
In-Reply-To: <592528@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528#issuecomment-7416729576
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592528 --additional-package _0wm-server.tests`
Commit: `028fb9c1520e00864e7a9bc63e814e82887067a9`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- _0wm-server.tests

  ✅ 3 packages built:

- _0wm-client
- _0wm-opmode
- _0wm-server

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- _0wm-server.tests

  ✅ 3 packages built:

- _0wm-client
- _0wm-opmode
- _0wm-server

---
### `aarch64-darwin`

  ✅ 1 test built:

- _0wm-server.tests

  ✅ 3 packages built:

- _0wm-client
- _0wm-opmode
- _0wm-server

---

_0wm-server.tests
<pre>    ^
  File &quot;/nix/store/vmbnnj3a6g6xmfs0ibfhmx4k50x5cpvx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 497, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/vmbnnj3a6g6xmfs0ibfhmx4k50x5cpvx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 996, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/vmbnnj3a6g6xmfs0ibfhmx4k50x5cpvx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1285, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/vmbnnj3a6g6xmfs0ibfhmx4k50x5cpvx-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1446, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>

---

_0wm-server.tests
<pre>machine # [  411.117995] systemd[853]: Created slice User Background Tasks Slice.
machine # [  411.152659] systemd[853]: Starting Cleanup of User&#x27;s Temporary Files and Directories...
machine # [  411.475886] systemd[853]: Finished Cleanup of User&#x27;s Temporary Files and Directories.
machine # [  943.146017] systemd[1]: Starting Cleanup of Temporary Directories...
machine # [  948.852699] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
machine # [  948.878451] systemd[1]: Finished Cleanup of Temporary Directories.
machine # [  948.985471] systemd[1]: systemd-tmpfiles-clean.service: Consumed 1.637s CPU time over 5.865s wall clock time, 1.9M memory peak.
[1239.79s] machine: Last OCR attempt failed. Text was: [&#x27;Display output is not active.\n\x0c&#x27;, &#x27;Display output is not active.\n\x0c&#x27;, &#x27;Displany onipnt §\n\nL\n\ne\n\nnod ai e,\n\x0c&#x27;]
[1239.81s] !!! Traceback (most recent call last):
[1239.81s] !!!   File &quot;&lt;string&gt;&quot;, line 27, in &lt;module&gt;
[1239.81s] !!!     machine.wait_for_text(r&quot;(Allow|visiting|site|this time|location)&quot;)
[1239.81s] !!!
[1239.81s] !!! RequestedAssertionFailed: action timed out after 972.08 seconds (timeout=900.0)
[1239.81s] cleanup
[1239.81s] kill QemuMachine (pid 46)
machine # qemu-system-aarch64: terminating on signal 15 from pid 46 (/nix/store/01kb7mraj8vbb2cyi8vg0l58swpxsk8m-python3-3.14.10/bin/python3.14)
machine # [2026-12-04T15:58:33Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-04T15:58:33Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-12-04T15:58:33Z INFO  virtiofsd] Client disconnected, shutting down
[1240.67s] (finished: cleanup, in 0.87 seconds)</pre>
