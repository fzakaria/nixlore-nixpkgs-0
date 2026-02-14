From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: move env variable(s) into env for structuredAttrs (F-G)
Date: Sat, 14 Feb 2026 15:17:25 +0000
Message-ID: <490354.c3902052034@nixpkgs.nixlore.dev>
In-Reply-To: <490354@nixpkgs.nixlore.dev>
References: <490354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490354#issuecomment-3902052034
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490354`
Commit: `5078d7902af44881094ae0f18e1c7c90bf7b8cca`

---
### `x86_64-linux`

  :white_check_mark: 73 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- edk2-uefi-shell
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- goldboot
- kraft
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.xen
- python314Packages.xen.boot
- python314Packages.xen.dev
- python314Packages.xen.doc
- python314Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMF-cloud-hypervisor.fd
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2-uefi-shell
- goldboot
- quickemu

---
### `x86_64-darwin`

  :x: 34 packages failed to build:

- tests.stdenv.structuredAttrsByDefault.hooks.compress-man-pages
- tests.stdenv.structuredAttrsByDefault.hooks.move-docs
- tests.stdenv.structuredAttrsByDefault.hooks.move-lib64
- tests.stdenv.structuredAttrsByDefault.hooks.move-sbin
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-all-broken-symlinks-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-all-broken-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-unreadable-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-unreadable-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs
- tests.stdenv.structuredAttrsByDefault.hooks.prune-libtool-files
- tests.stdenv.structuredAttrsByDefault.hooks.reproducible-builds
- tests.stdenv.structuredAttrsByDefault.hooks.set-source-date-epoch-to-latest
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions
- tests.stdenv.structuredAttrsByDefault.test-concat-strings-sep
- tests.stdenv.structuredAttrsByDefault.test-concat-to
- tests.stdenv.structuredAttrsByDefault.test-golden-example-structuredAttrs
- tests.stdenv.structuredAttrsByDefault.test-prepend-append-to-var
- tests.stdenv.structuredAttrsByDefault.test-structured-env-attrset

  :white_check_mark: 7 packages built:

- OVMF
- OVMF.fd
- OVMFFull
- OVMFFull.fd
- edk2-uefi-shell
- goldboot
- quickemu

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- tests.stdenv.structuredAttrsByDefault.hooks.compress-man-pages
- tests.stdenv.structuredAttrsByDefault.hooks.move-lib64
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-all-broken-symlinks-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-all-broken-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-unreadable-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-unreadable-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.patch-shebangs
- tests.stdenv.structuredAttrsByDefault.hooks.set-source-date-epoch-to-latest
- tests.stdenv.structuredAttrsByDefault.test-structured-env-attrset

  :white_check_mark: 22 packages built:

- tests.stdenv.structuredAttrsByDefault.hooks.move-docs
- tests.stdenv.structuredAttrsByDefault.hooks.move-sbin
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-broken-symlinks-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-dangling-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.fail-reflexive-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-broken-symlinks-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-dangling-symlink-relative-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-reflexive-symlink-absolute-allowed
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-absolute
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-outside-nix-store-relative
- tests.stdenv.structuredAttrsByDefault.hooks.no-broken-symlinks.pass-valid-symlink-relative
- tests.stdenv.structuredAttrsByDefault.hooks.prune-libtool-files
- tests.stdenv.structuredAttrsByDefault.hooks.reproducible-builds
- tests.stdenv.structuredAttrsByDefault.test-cc-wrapper-substitutions
- tests.stdenv.structuredAttrsByDefault.test-concat-strings-sep
- tests.stdenv.structuredAttrsByDefault.test-concat-to
- tests.stdenv.structuredAttrsByDefault.test-golden-example-structuredAttrs
- tests.stdenv.structuredAttrsByDefault.test-prepend-append-to-var
