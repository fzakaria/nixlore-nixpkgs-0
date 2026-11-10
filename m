From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.social-auth-core: fix build
Date: Tue, 10 Nov 2026 18:47:49 +0000
Message-ID: <586316.c6776178551@nixpkgs.nixlore.dev>
In-Reply-To: <586316@nixpkgs.nixlore.dev>
References: <586316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586316#issuecomment-6776178551
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586316 --tests`
Commit: `06b20a1b661bb44ef9221f2c288b9d66ab94a74a`

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- weblate
- weblate.tests.weblate
- peering-manager.tests.peering-manager

  ✅ 8 packages built:

- python314Packages.social-auth-core
- python314Packages.social-auth-app-django
- python313Packages.social-auth-core
- python313Packages.social-auth-app-django
- python314Packages.djoser
- python313Packages.djoser
- umap
- peering-manager

---

peering-manager.tests.peering-manager
<pre>machine # Destroying test database for alias &#x27;default&#x27;...
machine # [  126.784445] postgres[783]: [783] LOG:  checkpoint starting: immediate force wait
machine # [  126.975686] postgres[783]: [783] LOG:  checkpoint complete: wrote 1560 buffers (9.5%), wrote 4 SLRU buffers; 0 WAL file(s) added, 0 removed, 2 recycled; write=0.037 s, sync=0.141 s, total=0.192 s; sync files=1788, longest=0.002 s, average=0.001 s; distance=27304 kB, estimate=27304 kB; lsn=0/32228A0, redo lsn=0/3222848
machine # [  127.883009] sudo[1210]: pam_unix(sudo:session): session closed for user peering-manager
[129.77s] machine: output: Found 1092 test(s).
System check identified no issues (0 silenced).

[130.19s] !!! Test &quot;checks succeed&quot; failed with error: &quot;command `cd /nix/store/0k1c653pwrzymrnbddz3bqa16irk9ihv-peering-manager-1.10.4/opt/peering-manager ; peering-manager-manage test --no-input` failed (exit code 1)&quot;
[130.19s] !!! Traceback (most recent call last):
[130.19s] !!!   File &quot;&lt;string&gt;&quot;, line 19, in &lt;module&gt;
[130.19s] !!!     machine.succeed(
[130.19s] !!!
[130.19s] !!! RequestedAssertionFailed: command `cd /nix/store/0k1c653pwrzymrnbddz3bqa16irk9ihv-peering-manager-1.10.4/opt/peering-manager ; peering-manager-manage test --no-input` failed (exit code 1)
[130.19s] cleanup
[130.19s] kill QemuMachine (pid 45)
machine # qemu-system-aarch64: terminating on signal 15 from pid 45 (/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3.14)
machine # [2026-11-10T18:36:41Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-10T18:36:41Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-11-10T18:36:41Z INFO  virtiofsd] Client disconnected, shutting down
[130.46s] (finished: cleanup, in 0.27 seconds)</pre>
