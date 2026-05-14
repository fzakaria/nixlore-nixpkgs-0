From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] zfs_2_4: 2.4.1 -> 2.4.2; zfs_2_3: 2.3.6 -> 2.3.7; nixosTests.zfs: fix and test with systemd stage 1
Date: Thu, 14 May 2026 15:42:14 +0000
Message-ID: <520044.c4452222015@nixpkgs.nixlore.dev>
In-Reply-To: <520044@nixpkgs.nixlore.dev>
References: <520044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520044#issuecomment-4452222015
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520044`
Commit: `6699338179db98d5ddbacd42919726835c24dade`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- collectd

  :white_check_mark: 108 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- calamares.debug
- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- kdePackages.kpmcore
- kdePackages.kpmcore.debug
- kdePackages.kpmcore.dev
- kdePackages.kpmcore.devtools
- kdePackages.partitionmanager
- kdePackages.partitionmanager.debug
- kdePackages.partitionmanager.dev
- kdePackages.partitionmanager.devtools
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
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_10.zfs_2_4 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_4 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_4 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_2_3)
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_12.zfs_2_4, linuxPackages.zfs_unstable)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3)
- linuxKernel.packages.linux_hardened.zfs_2_4 (linuxKernel.packages.linux_6_12_hardened.zfs_2_4, linuxKernel.packages.linux_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_18.zfs_2_3
- linuxKernel.packages.linux_6_18.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxKernel.packages.linux_6_6.zfs_2_4 (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_7_0.zfs_2_3)
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_0.zfs_2_4, linuxPackages_latest.zfs_unstable)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_stable.zfs_2_3)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_2_4, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4, linuxPackages_zen.zfs_unstable)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perlPackages.SysVirt (perl540Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl540Packages.SysVirt.devdoc)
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
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sanoid
- tzpfms
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_2_3)
- zfs.dev (zfs_2_3.dev)
- zfs_2_4 (zfs_unstable)
- zfs_2_4.dev (zfs_unstable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer
