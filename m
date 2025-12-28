From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] wolfssl: 5.8.2 -> 5.8.4
Date: Sun, 28 Dec 2025 21:20:42 +0000
Message-ID: <474708.c3695058363@nixpkgs.nixlore.dev>
In-Reply-To: <474708@nixpkgs.nixlore.dev>
References: <474708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474708#issuecomment-3695058363
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474708`
Commit: `bd688bfbcdc0439824d9fb255cacf811260b5eb0`

---
### `aarch64-linux`

  :x: 36 packages failed to build:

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
- qemu_full
- qemu_full.doc
- qemu_full.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qtemu
- quickemu
- rkboot
- rpcs3
- simh
- vagrant
- vmctl

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 15 packages built:

- libubox-wolfssl
- qemu_test
- qemu_test.doc
- qemu_test.ga
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- ustream-ssl-wolfssl
- vde2
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib
