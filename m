From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.7.1 -> 2.8.4
Date: Fri, 28 Nov 2025 21:25:53 +0000
Message-ID: <466008.c3590520874@nixpkgs.nixlore.dev>
In-Reply-To: <466008@nixpkgs.nixlore.dev>
References: <466008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466008#issuecomment-3590520874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466008 --additional-package nfs-utils.passthru.tests --additional-package pkgsMusl.nfs-utils`
Commit: `ce52a617c66f721a773e366cc634f64f2bd9037c`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- ceph (ceph-dev)
- ceph-client (ceph-client.client, ceph-client.dev, ceph-client.doc, ceph-client.lib, ceph-client.man, ceph-dev.client, ceph.client)
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.client, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- multipass
- nfs-utils.passthru.tests.nfs3-simple
- pkgsMusl.nfs-utils
- pkgsMusl.nfs-utils.dev
- pkgsMusl.nfs-utils.lib
- pkgsMusl.nfs-utils.man
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  :white_check_mark: 87 packages built:

- appvm
- autofs5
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
- nfs-utils.passthru.tests.nfs4-kerberos
- nfs-utils.passthru.tests.nfs4-simple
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
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_3_5.ruby-libvirt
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
- zfs_unstable
- zfs_unstable.dev
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `x86_64-linux`

nfs-utils.passthru.tests.nfs3-simple
<pre>client1: must fail: time flock -n -s /data/lock true
client1 #
client1 # real  0m0.041s
client1 # user  0m0.004s
client1 # sys   0m0.000s
!!! Test &quot;locks survive server reboot&quot; failed with error: &quot;command `time flock -n -s /data/lock true` unexpectedly succeeded&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 43, in &lt;module&gt;
!!!     client1.fail(&quot;time flock -n -s /data/lock true&quot;)
!!!
!!! RequestedAssertionFailed: command `time flock -n -s /data/lock true` unexpectedly succeeded
cleanup
kill machine (pid 120)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
kill machine (pid 67)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
kill machine (pid 150)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)</pre>

pkgsMusl.nfs-utils
<pre>checking for memset... yes
checking for mkdir... yes
checking for pathconf... yes
checking for ppoll... yes
checking for realpath... yes
checking for rmdir... yes
checking for select... yes
checking for socket... yes
checking for strcasecmp... yes
checking for strchr... yes
checking for strdup... yes
checking for strerror... yes
checking for strrchr... yes
checking for strtol... yes
checking for strtoul... yes
checking for sigprocmask... yes
checking for name_to_handle_at... yes
checking for getrpcbynumber... no
checking for getrpcbynumber_r... no
configure: error: Neither getrpcbynumber_r nor getrpcbynumber are available</pre>
