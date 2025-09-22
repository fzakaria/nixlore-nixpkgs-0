From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: enable debug info
Date: Mon, 22 Sep 2025 06:34:05 +0000
Message-ID: <443556.c3317175676@nixpkgs.nixlore.dev>
In-Reply-To: <443556@nixpkgs.nixlore.dev>
References: <443556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443556#issuecomment-3317175676
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443556`
Commit: [`9c460b6e749241d87bc3179fef4d5ef2f4c3825d`](https://github.com/NixOS/nixpkgs/commit/9c460b6e749241d87bc3179fef4d5ef2f4c3825d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c460b6e749241d87bc3179fef4d5ef2f4c3825d..pull/443556/head))
Merge: [`cb7915f51592911efe718e33a289bdd0d98755a9`](https://github.com/NixOS/nixpkgs/commit/cb7915f51592911efe718e33a289bdd0d98755a9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17902496795

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga

  :white_check_mark: 48 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- goldboot
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rutabaga_gfx
- rutabaga_gfx.debug
- vagrant
- virt-v2v
- vmctl

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- qemu_full
- qemu_full.doc
- qemu_full.ga

  :white_check_mark: 33 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- goldboot
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- lima
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- nemu
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qtemu
- quickemu
- rkboot
- rutabaga_gfx
- rutabaga_gfx.debug
- vagrant
- vmctl

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

  :white_check_mark: 1 package built:

- rutabaga_gfx

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64

  :white_check_mark: 1 package built:

- rutabaga_gfx
