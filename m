From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: convert boolean values
Date: Wed, 22 Oct 2025 09:30:53 +0000
Message-ID: <453583.c3431353693@nixpkgs.nixlore.dev>
In-Reply-To: <453583@nixpkgs.nixlore.dev>
References: <453583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453583#issuecomment-3431353693
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453583 -p limine -p nixosTests.limine.bios -p nixosTests.limine.checksum -p nixosTests.limine.secureBoot -p nixosTests.limine.specialisations -p nixosTests.limine.uefi`
Commit: [`b8af8f2e3d726fb4e942fe459c922ec71338b8d1`](https://github.com/NixOS/nixpkgs/commit/b8af8f2e3d726fb4e942fe459c922ec71338b8d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8af8f2e3d726fb4e942fe459c922ec71338b8d1..pull/453583/head))
Merge: [`18137e63d81835110571f9128a065506e7460b5a`](https://github.com/NixOS/nixpkgs/commit/18137e63d81835110571f9128a065506e7460b5a)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/18711514426

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.limine.secureBoot

  :white_check_mark: 4 tests built:

- nixosTests.limine.bios
- nixosTests.limine.checksum
- nixosTests.limine.specialisations
- nixosTests.limine.uefi

  :white_check_mark: 4 packages built:

- limine
- limine.dev (limine.dev.dev, limine.dev.doc, limine.dev.man)
- limine.doc (limine.doc.dev, limine.doc.doc, limine.doc.man)
- limine.man (limine.man.dev, limine.man.doc, limine.man.man)

---

Error logs: `x86_64-linux`

nixosTests.limine.secureBoot
<pre>         File: └─/boot//efi/limine/BOOTX64.EFI

Boot Loader Entry Locations:
          ESP: /boot (/dev/disk/by-partuuid/1c06f03b-704e-4657-b9cd-681a087a2fdc, $BOOT)
       config: /boot//loader/loader.conf: No such file or directory
        token: nixos

0 entries, no entry could be determined as default.

!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 2, in &lt;module&gt;
!!!     assert &quot;Secure Boot: enabled (user)&quot; in machine.succeed(&quot;bootctl status&quot;)
!!!
!!! RequestedAssertionFailed: command `bootctl status` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
machine # [    7.741390] system
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
