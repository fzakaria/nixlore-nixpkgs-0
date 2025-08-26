From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_3: 2.3.3 -> 2.3.4
Date: Tue, 26 Aug 2025 01:47:37 +0000
Message-ID: <436930.r3153558879@nixpkgs.nixlore.dev>
In-Reply-To: <436930@nixpkgs.nixlore.dev>
References: <436930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436930#pullrequestreview-3153558879
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran NixOS tests on x86_64-linux, verified hash, change looks good. Seems most of the failed dependents are due to existing issues.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `76d0d62adb9e343ac420c4f7b8e8997e5d8ec7a6`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- htcondor
- linuxKernel.packages.linux_5_4_hardened.zfs_2_3

  :x: 17 packages failed to build:

- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man
- linuxKernel.packages.linux_latest_libre.zfs_2_3
- linuxKernel.packages.linux_libre.zfs_2_3
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- samba4Full
- samba4Full.dev
- samba4Full.man
- virt-top

  :white_check_mark: 90 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- calamares.debug
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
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
- libsForQt5.partitionmanager
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_10_hardened.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_5_15_hardened.zfs_2_3
- linuxKernel.packages.linux_5_4.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_12.zfs_2_3
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3)
- linuxKernel.packages.linux_6_15.zfs_2_3
- linuxKernel.packages.linux_6_16.zfs_2_3
- linuxKernel.packages.linux_6_1_hardened.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6_hardened.zfs_2_3
- linuxKernel.packages.linux_lqx.zfs_2_3
- linuxKernel.packages.linux_xanmod.zfs_2_3
- linuxKernel.packages.linux_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_stable.zfs_2_3)
- linuxKernel.packages.linux_zen.zfs_2_3
- mgmt
- minikube
- multipass
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perl540Packages.SysVirt
- perl540Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.py-libzfs
- python312Packages.py-libzfs.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sanoid
- vagrant
- virt-manager
- virt-manager-qt
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs
- zfs.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
