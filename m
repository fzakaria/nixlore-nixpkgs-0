From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] edk2: add patches for CVE-2026-14968 and CVE-2026-18448
Date: Wed, 09 Dec 2026 18:04:03 +0000
Message-ID: <599829.r6266326361@nixpkgs.nixlore.dev>
In-Reply-To: <599829@nixpkgs.nixlore.dev>
References: <599829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599829#pullrequestreview-6266326361
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599829 --additional-package edk2.tests`
Commit: `60c1a73ee2304aeb4c8bbb415a818af1d15ccb1d`

---
### `x86_64-linux`

  ✅ 2 tests built:

- edk2.tests.systemdBootExtraEntries
- edk2.tests.uefiUsb

  ✅ 45 packages built:

- OVMF
- OVMF-xen
- OVMF-cloud-hypervisor
- OVMF-inteltdx
- OVMF-amdsev
- OVMFFull
- edk2
- edk2-uefi-shell
- collectd
- appvm
- field-monitor
- gnome-boxes
- goldboot
- kraft
- libguestfs (python314Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- quickemu
- quickgui
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- diffoscope
- virt-viewer
- virtnbdbackup
- xen-guest-agent
- virt-v2v

Reviewed-by: mjoerg <mjoerg@users.noreply.github.com>
