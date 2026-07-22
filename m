From: "averyterrel" <averyterrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel configuration change request: CONFIG_BSD_DISKLABEL
Date: Wed, 22 Jul 2026 23:10:06 +0000
Message-ID: <544712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544712
X-GitHub-Login: averyterrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current nixos kernel has CONFIG_BSD_DISKLABEL turned off, and I'd like to have it enabled.

I often mount BSD disk images, and CONFIG_UFS_FS is already enabled as a module, so this change pairs with that quite nicely.

Arch enables it in their kernel, and Debian enables it (only) on their x86_64 kernel.

https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/blob/e4526dab/config.x86_64#L1134
https://salsa.debian.org/kernel-team/linux/-/blob/5c77f3fa/debian/config/amd64/config#L181

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544712
