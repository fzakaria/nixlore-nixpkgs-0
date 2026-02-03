From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.8.4 -> 2.8.5
Date: Tue, 03 Feb 2026 08:24:52 +0000
Message-ID: <486332.c3839817118@nixpkgs.nixlore.dev>
In-Reply-To: <486332@nixpkgs.nixlore.dev>
References: <486332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486332#issuecomment-3839817118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 486332 --additional-package nfs-utils.tests`
Commit: `485b541d54805ed75670e50e65021d3e4ae0fca4`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cockpit-zfs
- nfs-utils.tests.nfs3-simple
- python314Packages.sss

  :white_check_mark: 99 packages built:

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
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python313Packages.sss
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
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
- zfs (zfs_2_4, zfs_unstable)
- zfs.dev (zfs_2_4.dev, zfs_unstable.dev)
- zfs.man (zfs_2_4.man, zfs_unstable.man)
- zfs_2_3
- zfs_2_3.dev
- zfs_2_3.man
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `x86_64-linux`

nfs-utils.tests.nfs3-simple
<pre>client1 # sys   0m0.004s
!!! Test &quot;locks survive server reboot&quot; failed with error: &quot;command `time flock -n -s /data/lock true` unexpectedly succeeded&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 43, in &lt;module&gt;
!!!     client1.fail(&quot;time flock -n -s /data/lock true&quot;)
!!!
!!! RequestedAssertionFailed: command `time flock -n -s /data/lock true` unexpectedly succeeded
cleanup
kill machine (pid 126)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 66)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 153)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
vde_switch: vde_switch: (finished: cleanup, in 0.01 seconds)
Caught signal 15, cleaning up and exiting</pre>
