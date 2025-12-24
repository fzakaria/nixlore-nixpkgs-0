From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.41.2 -> 2.41.3
Date: Wed, 24 Dec 2025 20:19:20 +0000
Message-ID: <473698.c3690456836@nixpkgs.nixlore.dev>
In-Reply-To: <473698@nixpkgs.nixlore.dev>
References: <473698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473698#issuecomment-3690456836
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473698 --package llvmPackages.stdenv --package util-linux --package bash`
Commit: `ce227d4c5d91fcafee956481446bb1fea041eb25`

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- llvmPackages.stdenv
- util-linux
- util-linux.bin (util-linux.bin.bin, util-linux.bin.debug, util-linux.bin.dev, util-linux.bin.lastlog, util-linux.bin.lib, util-linux.bin.login, util-linux.bin.man, util-linux.bin.mount, util-linux.bin.swap)
- util-linux.debug (util-linux.debug.bin, util-linux.debug.debug, util-linux.debug.dev, util-linux.debug.lastlog, util-linux.debug.lib, util-linux.debug.login, util-linux.debug.man, util-linux.debug.mount, util-linux.debug.swap)
- util-linux.dev (util-linux.dev.bin, util-linux.dev.debug, util-linux.dev.dev, util-linux.dev.lastlog, util-linux.dev.lib, util-linux.dev.login, util-linux.dev.man, util-linux.dev.mount, util-linux.dev.swap)
- util-linux.lastlog (util-linux.lastlog.bin, util-linux.lastlog.debug, util-linux.lastlog.dev, util-linux.lastlog.lastlog, util-linux.lastlog.lib, util-linux.lastlog.login, util-linux.lastlog.man, util-linux.lastlog.mount, util-linux.lastlog.swap)
- util-linux.lib (util-linux.lib.bin, util-linux.lib.debug, util-linux.lib.dev, util-linux.lib.lastlog, util-linux.lib.lib, util-linux.lib.login, util-linux.lib.man, util-linux.lib.mount, util-linux.lib.swap)
- util-linux.login (util-linux.login.bin, util-linux.login.debug, util-linux.login.dev, util-linux.login.lastlog, util-linux.login.lib, util-linux.login.login, util-linux.login.man, util-linux.login.mount, util-linux.login.swap)
- util-linux.man (util-linux.man.bin, util-linux.man.debug, util-linux.man.dev, util-linux.man.lastlog, util-linux.man.lib, util-linux.man.login, util-linux.man.man, util-linux.man.mount, util-linux.man.swap)
- util-linux.mount (util-linux.mount.bin, util-linux.mount.debug, util-linux.mount.dev, util-linux.mount.lastlog, util-linux.mount.lib, util-linux.mount.login, util-linux.mount.man, util-linux.mount.mount, util-linux.mount.swap)
- util-linux.swap (util-linux.swap.bin, util-linux.swap.debug, util-linux.swap.dev, util-linux.swap.lastlog, util-linux.swap.lib, util-linux.swap.login, util-linux.swap.man, util-linux.swap.mount, util-linux.swap.swap)

  :white_check_mark: 6 packages built:

- bash
- bash.debug (bash.debug.debug, bash.debug.dev, bash.debug.doc, bash.debug.info, bash.debug.man)
- bash.dev (bash.dev.debug, bash.dev.dev, bash.dev.doc, bash.dev.info, bash.dev.man)
- bash.doc (bash.doc.debug, bash.doc.dev, bash.doc.doc, bash.doc.info, bash.doc.man)
- bash.info (bash.info.debug, bash.info.dev, bash.info.doc, bash.info.info, bash.info.man)
- bash.man (bash.man.debug, bash.man.dev, bash.man.doc, bash.man.info, bash.man.man)
