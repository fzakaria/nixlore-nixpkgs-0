From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Sun, 08 Feb 2026 08:33:34 +0000
Message-ID: <485821.c3866527493@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#issuecomment-3866527493
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485821 --package selinuxPackages.semodule-utils --package pkgsCross.gnu64.selinuxPackages.selinux-python --package selinuxPackages.checkpolicy --package pkgsCross.riscv64.selinuxPackages.selinux-python --package selinuxPackages.selinux-refpolicy --package selinuxPackages.libselinux --package selinuxPackages.libsemanage --package selinuxPackages.policycoreutils --package selinuxPackages.selinux-python --package selinuxPackages.libsepol --package selinuxPackages.setools --package selinuxPackages.selinux-sandbox`
Commit: `0be26102202629fc14a399708188a9743d99b546`

---
### `aarch64-linux`

  :x: 22 packages failed to build:

- pkgsCross.gnu64.selinuxPackages.selinux-python
- pkgsCross.riscv64.selinuxPackages.selinux-python
- selinuxPackages.checkpolicy
- selinuxPackages.libselinux
- selinuxPackages.libselinux.bin (selinuxPackages.libselinux.bin.bin, selinuxPackages.libselinux.bin.dev, selinuxPackages.libselinux.bin.man)
- selinuxPackages.libselinux.dev (selinuxPackages.libselinux.dev.bin, selinuxPackages.libselinux.dev.dev, selinuxPackages.libselinux.dev.man)
- selinuxPackages.libselinux.man (selinuxPackages.libselinux.man.bin, selinuxPackages.libselinux.man.dev, selinuxPackages.libselinux.man.man)
- selinuxPackages.libsemanage
- selinuxPackages.libsemanage.dev (selinuxPackages.libsemanage.dev.dev, selinuxPackages.libsemanage.dev.man, selinuxPackages.libsemanage.dev.py)
- selinuxPackages.libsemanage.man (selinuxPackages.libsemanage.man.dev, selinuxPackages.libsemanage.man.man, selinuxPackages.libsemanage.man.py)
- selinuxPackages.libsemanage.py (selinuxPackages.libsemanage.py.dev, selinuxPackages.libsemanage.py.man, selinuxPackages.libsemanage.py.py)
- selinuxPackages.libsepol
- selinuxPackages.libsepol.bin (selinuxPackages.libsepol.bin.bin, selinuxPackages.libsepol.bin.dev, selinuxPackages.libsepol.bin.man)
- selinuxPackages.libsepol.dev (selinuxPackages.libsepol.dev.bin, selinuxPackages.libsepol.dev.dev, selinuxPackages.libsepol.dev.man)
- selinuxPackages.libsepol.man (selinuxPackages.libsepol.man.bin, selinuxPackages.libsepol.man.dev, selinuxPackages.libsepol.man.man)
- selinuxPackages.policycoreutils
- selinuxPackages.selinux-python
- selinuxPackages.selinux-refpolicy
- selinuxPackages.selinux-sandbox
- selinuxPackages.semodule-utils
- selinuxPackages.setools
- selinuxPackages.setools.dist (selinuxPackages.setools.dist.dist)
