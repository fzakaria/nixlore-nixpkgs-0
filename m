From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] xen: patch with XSAs 515-520
Date: Tue, 20 Oct 2026 16:49:48 +0000
Message-ID: <575769.r5588497636@nixpkgs.nixlore.dev>
In-Reply-To: <575769@nixpkgs.nixlore.dev>
References: <575769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575769#pullrequestreview-5588497636
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like the patches do not apply cleanly.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575769`
Commit: `68449db81237a198456d36b20d07d8f8e4df35c8`

---
### `x86_64-linux`

  ❌ 35 packages failed to build:

- collectd
- kraft
- appvm
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- field-monitor
- python313Packages.libvirt
- xen (python313Packages.xen)
- fdroidserver
- python314Packages.libvirt
- python314Packages.xen
- libguestfs (python313Packages.guestfs)
- rubyPackages_3_3.ruby-libvirt
- python314Packages.guestfs
- rubyPackages_4_0.ruby-libvirt
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- qemu_xen
- gnome-boxes
- virt-viewer
- virtnbdbackup
- xen-guest-agent
- virt-manager
- vagrant
- virt-top
- virt-v2v
- diffoscope

---

xen
<pre>patching file tools/hotplug/Linux/xendomains.in
applying patch /nix/store/dyyki5y9i683cdfaxjw74wn7h5sn3csp-xsa509.patch
patching file xen/drivers/passthrough/x86/hvm.c
applying patch /nix/store/drrrx9h7fpfgnlq30r38pkxv0cm7z1g2-xsa510.patch
patching file xen/arch/x86/hvm/emulate.c
Hunk #1 succeeded at 293 (offset -15 lines).
applying patch /nix/store/54k09r1rwg26j4hlczmnqsbzxcvr8xgh-xsa511-4.20.patch
patching file xen/common/memory.c
patching file xen/common/page_alloc.c
patching file xen/include/xen/mm.h
applying patch /nix/store/l43hgkaqgr4gh3qv773frz0ls773kfsn-xsa512-1.patch
patching file tools/ocaml/xenstored/history.ml
patching file tools/ocaml/xenstored/process.ml
applying patch /nix/store/brlw0vc71lqz7pxh5z79b7wgvcbiwp40-xsa512-2.patch
patching file tools/ocaml/xenstored/connection.ml
patching file tools/ocaml/xenstored/process.ml
applying patch /nix/store/hq992jc3iv82szyqxnc8d066m2nnq182-xsa514.patch
patching file tools/xenstored/watch.c
Hunk #1 FAILED at 354.
1 out of 1 hunk FAILED -- saving rejects to file tools/xenstored/watch.c.rej</pre>
