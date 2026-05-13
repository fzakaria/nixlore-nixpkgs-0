From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs_2_4: 2.4.1 -> 2.4.2
Date: Wed, 13 May 2026 08:01:31 +0000
Message-ID: <519604.c4438711914@nixpkgs.nixlore.dev>
In-Reply-To: <519604@nixpkgs.nixlore.dev>
References: <519604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519604#issuecomment-4438711914
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519604`
Commit: [`c7e2f5b8ad54e4193e6b630cf462678cbf24e203`](https://github.com/NixOS/nixpkgs/commit/c7e2f5b8ad54e4193e6b630cf462678cbf24e203) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7e2f5b8ad54e4193e6b630cf462678cbf24e203..pull/519604/head))
Merge: [`25efc89b13d2b228f4f8af2c297a155c9f4c2de6`](https://github.com/NixOS/nixpkgs/commit/25efc89b13d2b228f4f8af2c297a155c9f4c2de6)

Logs: https://github.com/matdibu/nixpkgs-review-gha/actions/runs/25782026442

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.zfs_2_4

  :white_check_mark: 77 packages built:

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
- linuxKernel.packages.linux_5_15.zfs_2_4
- linuxKernel.packages.linux_6_1.zfs_2_4
- linuxKernel.packages.linux_6_12.zfs_2_4
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4)
- linuxKernel.packages.linux_6_6.zfs_2_4
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_0.zfs_2_4)
- linuxPackages_xanmod.zfs_2_4 (linuxKernel.packages.linux_xanmod.zfs_2_4)
- linuxPackages_xanmod_latest.zfs_2_4 (linuxKernel.packages.linux_xanmod_latest.zfs_2_4, linuxPackages_xanmod_stable.zfs_2_4)
- linuxPackages_zen.zfs_2_4 (linuxKernel.packages.linux_zen.zfs_2_4)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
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
- zfs (zfs_2_4)
- zfs.dev (zfs_2_4.dev)
- zfs.man (zfs_2_4.man)
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.zfs_2_4
<pre>  CC [M]  /build/source/module/os/linux/zfs/zpl_file_range.o
  CC [M]  /build/source/module/os/linux/zfs/zpl_inode.o
  CC [M]  /build/source/module/os/linux/zfs/zpl_super.o
  CC [M]  /build/source/module/os/linux/zfs/zpl_xattr.o
  CC [M]  /build/source/module/os/linux/zfs/zvol_os.o
/build/source/module/os/linux/zfs/zpl_super.c: In function &#x27;zpl_parse_param&#x27;:
/build/source/module/os/linux/zfs/zpl_super.c:618:19: error: implicit declaration of function &#x27;vfs_parse_fs_param_source&#x27;; did you mean &#x27;vfs_parse_fs_param&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  618 |         int opt = vfs_parse_fs_param_source(fc, param);
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                   vfs_parse_fs_param
make[5]: *** [/nix/store/cw11bnbbd4id2z4l91v473fi9v15c4qd-linux-5.10.255-dev/lib/modules/5.10.255/source/scripts/Makefile.build:286: /build/source/module/os/linux/zfs/zpl_super.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/cw11bnbbd4id2z4l91v473fi9v15c4qd-linux-5.10.255-dev/lib/modules/5.10.255/source/Makefile:1853: /build/source/module] Error 2
make[3]: *** [/nix/store/cw11bnbbd4id2z4l91v473fi9v15c4qd-linux-5.10.255-dev/lib/modules/5.10.255/source/Makefile:192: __sub-make] Error 2
make[3]: Leaving directory &#x27;/nix/store/cw11bnbbd4id2z4l91v473fi9v15c4qd-linux-5.10.255-dev/lib/modules/5.10.255/build&#x27;
make[2]: *** [Makefile:57: modules-Linux] Error 2
make[2]: Leaving directory &#x27;/build/source/module&#x27;
make[1]: *** [Makefile:12775: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:4954: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.zfs_2_4

  :white_check_mark: 70 packages built:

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
- linuxKernel.packages.linux_5_15.zfs_2_4
- linuxKernel.packages.linux_6_1.zfs_2_4
- linuxKernel.packages.linux_6_12.zfs_2_4
- linuxPackages.zfs_2_4 (linuxKernel.packages.linux_6_18.zfs_2_4)
- linuxKernel.packages.linux_6_6.zfs_2_4
- linuxPackages_latest.zfs_2_4 (linuxKernel.packages.linux_7_0.zfs_2_4)
- mgmt
- minikube
- nagiosPlugins.check_zfs
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- sanoid
- tzpfms
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_2_4)
- zfs.dev (zfs_2_4.dev)
- zfs.man (zfs_2_4.man)
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.zfs_2_4
<pre>  CC [M]  /build/source/module/os/linux/zfs/zpl_file_range.o
  CC [M]  /build/source/module/os/linux/zfs/zpl_inode.o
  CC [M]  /build/source/module/os/linux/zfs/zpl_super.o
  CC [M]  /build/source/module/os/linux/zfs/zpl_xattr.o
  CC [M]  /build/source/module/os/linux/zfs/zvol_os.o
/build/source/module/os/linux/zfs/zpl_super.c: In function &#x27;zpl_parse_param&#x27;:
/build/source/module/os/linux/zfs/zpl_super.c:618:19: error: implicit declaration of function &#x27;vfs_parse_fs_param_source&#x27;; did you mean &#x27;vfs_parse_fs_param&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  618 |         int opt = vfs_parse_fs_param_source(fc, param);
      |                   ^~~~~~~~~~~~~~~~~~~~~~~~~
      |                   vfs_parse_fs_param
make[5]: *** [/nix/store/vkc1bri85brnim524g72ani24smd4q3n-linux-5.10.255-dev/lib/modules/5.10.255/source/scripts/Makefile.build:286: /build/source/module/os/linux/zfs/zpl_super.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/vkc1bri85brnim524g72ani24smd4q3n-linux-5.10.255-dev/lib/modules/5.10.255/source/Makefile:1853: /build/source/module] Error 2
make[3]: *** [/nix/store/vkc1bri85brnim524g72ani24smd4q3n-linux-5.10.255-dev/lib/modules/5.10.255/source/Makefile:192: __sub-make] Error 2
make[3]: Leaving directory &#x27;/nix/store/vkc1bri85brnim524g72ani24smd4q3n-linux-5.10.255-dev/lib/modules/5.10.255/build&#x27;
make[2]: *** [Makefile:57: modules-Linux] Error 2
make[2]: Leaving directory &#x27;/build/source/module&#x27;
make[1]: *** [Makefile:12775: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:4954: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
