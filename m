From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] zfs_2_4: 2.4.1 -> 2.4.2; zfs_2_3: 2.3.6 -> 2.3.7; nixosTests.zfs: fix and test with systemd stage 1
Date: Wed, 13 May 2026 22:38:21 +0000
Message-ID: <519944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519944
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See individual commits and msgs for details.

## Things done

Ran `nix-build -A zfs_2_3.passthru.tests -A zfs_2_4.passthru.tests -A nixosTests.zfs --keep-going` plus nixpkgs-review (based on nixos-unstable, results below).

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `bb9becb05b258b9aec479f7d1aa8fc2e4fe459dd`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- haskellPackages.batchd-libvirt
- haskellPackages.batchd-libvirt.doc
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- haskellPackages.libzfs
- haskellPackages.libzfs.doc
- htcondor

  :white_check_mark: 94 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- calamares-nixos.debug
- calamares.debug
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- guestfs-tools
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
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
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxKernel.packages.linux_6_18.zfs_2_3
- linuxKernel.packages.linux_6_18.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxKernel.packages.linux_7_0.zfs_2_3
- linuxKernel.packages.linux_7_0.zfs_2_4 (linuxKernel.packages.linux_7_0.zfs_unstable)
- linuxKernel.packages.linux_xanmod.zfs_2_3
- linuxKernel.packages.linux_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxKernel.packages.linux_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_stable.zfs_2_3)
- linuxKernel.packages.linux_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_unstable, linuxKernel.packages.linux_xanmod_stable.zfs_2_4, linuxKernel.packages.linux_xanmod_stable.zfs_unstable)
- linuxKernel.packages.linux_zen.zfs_2_3
- linuxKernel.packages.linux_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt
- perl5Packages.SysVirt
- perl5Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- tzpfms
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_unstable)
- zfs.dev (zfs_unstable.dev)
- zfs.man (zfs_unstable.man)
- zfs_2_3
- zfs_2_3.dev
- zfs_2_3.man
- zfstools
- zpool-auto-expand-partitions
- zxfer

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519944
base-commit: af65a27f9dde8c5654bb2c3b4e24d39adc1adc31
