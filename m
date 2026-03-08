From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.11] nfs-utils: 2.7.1 -> 2.8.6
Date: Sun, 08 Mar 2026 05:49:33 +0000
Message-ID: <497814.c4018414722@nixpkgs.nixlore.dev>
In-Reply-To: <497814@nixpkgs.nixlore.dev>
References: <497814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497814#issuecomment-4018414722
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497814 --additional-package nfs-utils.tests`
Commit: `38df53fa71c93bd5e7a3433556e1f606de80ecb5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nfs-utils.tests.nfs3-simple

  :white_check_mark: 104 packages built:

- appvm
- autofs5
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
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
- field-monitor
- freeipa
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
- lockbook
- mgmt
- minikube
- nagiosPlugins.check_zfs
- nfs-ganesha
- nfs-ganesha.man
- nfs-ganesha.tools
- nfs-utils
- nfs-utils.dev
- nfs-utils.lib
- nfs-utils.man
- nfs-utils.tests.nfs4-kerberos
- nfs-utils.tests.nfs4-simple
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
- python312Packages.sss
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.sss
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
- sssd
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
- zfs_2_4
- zfs_2_4.dev
- zfs_unstable
- zfs_unstable.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `x86_64-linux`

nfs-utils.tests.nfs3-simple
<pre>client1:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
client1: Guest root shell did not produce any data yet...
client1:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
client1: Guest root shell did not produce any data yet...
client1:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
client1: Guest root shell did not produce any data yet...
client1:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill machine (pid 39)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3.13)
kill machine (pid 60)
cleanup
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3.13)
kill machine (pid 39)
kill machine (pid 60)
kill machine (pid 11)
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/44rn0p64x92bnnh7cwn6x6ybvflybmvz-python3-3.13.12/bin/python3.13)
kill vlan (pid 9)
Terminated                 /nix/store/28h85hr0w6v9y3dza2qz3dvmx2qwkpz1-nixos-test-driver-nfs/bin/nixos-test-driver -o $out</pre>
