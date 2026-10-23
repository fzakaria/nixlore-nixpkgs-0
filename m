From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librenms: 26.9.1.1 -> 26.10.2
Date: Fri, 23 Oct 2026 09:30:44 +0000
Message-ID: <577724.c6361849887@nixpkgs.nixlore.dev>
In-Reply-To: <577724@nixpkgs.nixlore.dev>
References: <577724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577724#issuecomment-6361849887
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577724 --additional-package nixosTests.librenms`
Commit: `c79d8d875a332f9ddb7c935348326fad3bd2c5b8`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.librenms

  ✅ 1 package built:

- librenms

---

nixosTests.librenms
<pre>librenms # [   37.650476] systemd[1]: Failed to start LibreNMS API init.
librenms # [   37.653540] systemd[1]: Reached target Multi-User System.
librenms # [   37.655206] systemd[1]: Startup finished in 1.008s (kernel) + 3.545s (initrd) + 33.100s (userspace) = 37.654s.
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     librenms.wait_for_unit(&quot;lnms-api-init.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;lnms-api-init.service&quot; reached state &quot;failed&quot;
cleanup
kill QemuMachine (pid 49)
librenms # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
librenms # [2026-10-23T09:27:44Z INFO  virtiofsd] Client disconnected, shutting down
librenms # [2026-10-23T09:27:44Z INFO  virtiofsd] Client disconnected, shutting down
librenms # [2026-10-23T09:27:44Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 50)
snmphost # qemu-system-x86_64: terminating on signal 15 from pid 41 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
snmphost # [2026-10-23T09:27:44Z INFO  virtiofsd] Client disconnected, shutting down
snmphost # [2026-10-23T09:27:44Z INFO  virtiofsd] Client disconnected, shutting down
snmphost # [2026-10-23T09:27:44Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.27 seconds)</pre>
