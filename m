From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: 1.30.2 -> 1.31.0
Date: Tue, 24 Nov 2026 21:20:18 +0000
Message-ID: <577082.c7144795912@nixpkgs.nixlore.dev>
In-Reply-To: <577082@nixpkgs.nixlore.dev>
References: <577082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577082#issuecomment-7144795912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577082 --additional-package freshrss.tests`
Commit: `c7481266e65862e6c74ce5552007709992ee8fae`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- freshrss.tests.freshrss.updater

  ✅ 6 tests built:

- freshrss.tests.freshrss.nginx-sqlite
- freshrss.tests.freshrss.extensions
- freshrss.tests.freshrss.caddy-sqlite
- freshrss.tests.freshrss.http-auth
- freshrss.tests.freshrss.none-auth
- freshrss.tests.freshrss.pgsql

  ✅ 1 package built:

- freshrss

---

freshrss.tests.freshrss.updater
<pre>machine # [   22.662288] dhcpcd[641]: eth0: leased 10.0.2.15 for 86400 seconds
machine # [   22.663783] dhcpcd[641]: eth0: adding route to 10.0.2.0/24
machine # [   22.667587] dhcpcd[641]: eth0: adding default route via 10.0.2.2
machine # [   22.916472] systemd[1]: Started DHCP Client.
machine # [   22.919962] systemd[1]: Reached target Multi-User System.
machine # [   22.921608] systemd[1]: Startup finished in 1.274s (kernel) + 5.722s (initrd) + 15.923s (userspace) = 22.920s.
[25.70s] machine: (finished: waiting for unit multi-user.target, in 25.69 seconds)
[25.70s] machine: waiting for unit freshrss-config.service
[25.82s] !!! Traceback (most recent call last):
[25.82s] !!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
[25.82s] !!!     machine.wait_for_unit(&quot;freshrss-config.service&quot;)
[25.82s] !!!
[25.82s] !!! RequestedAssertionFailed: unit &quot;freshrss-config.service&quot; reached state &quot;failed&quot;
[25.82s] cleanup
[25.82s] kill QemuMachine (pid 47)
machine # qemu-system-x86_64: terminating on signal 15 from pid 47 (/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14)
machine # [2026-11-24T21:20:16Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-24T21:20:16Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-24T21:20:16Z INFO  virtiofsd] Client disconnected, shutting down
[26.02s] (finished: cleanup, in 0.20 seconds)</pre>
