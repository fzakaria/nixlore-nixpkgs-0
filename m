From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: 2.8.5 -> 2.8.6
Date: Sun, 08 Mar 2026 03:53:26 +0000
Message-ID: <497748.c4018199597@nixpkgs.nixlore.dev>
In-Reply-To: <497748@nixpkgs.nixlore.dev>
References: <497748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497748#issuecomment-4018199597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497748 --additional-package nfs-utils.tests`
Commit: `b419cdf5a60eb6a816fd125f5325d3be6571dbf5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nfs-utils.tests.nfs3-simple
- python314Packages.sss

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
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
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
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- sssd
- sssd.debug
- sssd.dev
- sssd.man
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
<pre>client1 # sys   0m0.002s
!!! Test &quot;locks survive server reboot&quot; failed with error: &quot;command `time flock -n -s /data/lock true` unexpectedly succeeded&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 43, in &lt;module&gt;
!!!     client1.fail(&quot;time flock -n -s /data/lock true&quot;)
!!!
!!! RequestedAssertionFailed: command `time flock -n -s /data/lock true` unexpectedly succeeded
cleanup
kill machine (pid 97)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 60)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill machine (pid 121)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/bin/python3.13)
vde_switch: EOF data port: Interrupted system call
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
vde_switch: Caught signal 15, cleaning up and exiting</pre>
