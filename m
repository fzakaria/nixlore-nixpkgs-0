From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_3: 2.3.3 -> 2.3.4
Date: Tue, 26 Aug 2025 01:05:28 +0000
Message-ID: <436930.c3222205260@nixpkgs.nixlore.dev>
In-Reply-To: <436930@nixpkgs.nixlore.dev>
References: <436930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436930#issuecomment-3222205260
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436930`
Commit: `7b7f93af755f48c0ab47411a33d97a26a92ef0af`

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- ceph-csi
- docker-machine-kvm2
- linuxKernel.packages.linux_5_4.zfs_2_3
- qemu_full
- qemu_full.doc
- qemu_full.ga
- virt-top

  :white_check_mark: 75 packages built:

- appvm
- booster
- calamares
- calamares-nixos
- calamares.debug
- ceph (ceph-dev)
- ceph-client
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib, libceph.dev, libceph.doc, libceph.lib, libceph.man)
- ceph.man (ceph-dev.man)
- collectd
- easysnap
- facter
- fdroidserver
- fdroidserver.dist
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
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_5_10.zfs_2_3
- linuxKernel.packages.linux_5_15.zfs_2_3
- linuxKernel.packages.linux_6_1.zfs_2_3
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_2_3)
- linuxKernel.packages.linux_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3)
- linuxKernel.packages.linux_6_15.zfs_2_3
- linuxKernel.packages.linux_6_15_hardened.zfs_2_3
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_6_16.zfs_2_3)
- linuxKernel.packages.linux_6_6.zfs_2_3
- linuxPackages_latest-libre.zfs_2_3 (linuxKernel.packages.linux_latest_libre.zfs_2_3)
- linuxPackages-libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_2_3)
- mgmt
- minikube
- nagiosPlugins.check_zfs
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
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- sanoid
- vagrant
- virt-manager
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- zfs (zfs_2_3)
- zfs.dev (zfs_2_3.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer

---

Error logs: `aarch64-linux`

ceph-csi
<pre>Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: SHELL=/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/bash
cephcsi image settings: quay.io/cephcsi/cephcsi version v3.14.1
/nix/store/5z7w1hywa0i56d4a90fs77dj6im21jkf-bash-5.3p3/bin/bash: line 1: git: command not found
if [ ! -d ./vendor ]; then (go mod tidy && go mod vendor); fi
GOOS=linux go build -tags=squid,ceph_preview -mod vendor -a -ldflags '-X github.com/ceph/ceph-csi/internal/util.GitCommit= -X github.com/ceph/ceph-csi/internal/util.DriverVersion=v3.14.1' -o _output/cephcsi ./cmd/
# github.com/ceph/ceph-csi/internal/util/fscrypt
../cc0wSJaJ.s: Assembler messages:
../cc0wSJaJ.s: Fatal error: $WORK/b1096/_x002.o: No space left on device
# k8s.io/client-go/informers/storagemigration
compile: writing output: write $WORK/b1051/_pkg_.a: no space left on device
# github.com/ceph/go-ceph/cephfs
cgo: write ../cgo-gcc-input-4079299269.c: no space left on device
# github.com/ceph/go-ceph/rbd
../ccxHqKh1.s: Assembler messages:
../ccxHqKh1.s: Fatal error: $WORK/b1154//_cgo_.o: No space left on device
# k8s.io/client-go/informers/storage
compile: writing output: write $WORK/b1044/_pkg_.a: no space left on device
make: *** [Makefile:174: cephcsi] Error 1</pre>

docker-machine-kvm2
<pre>https://cache.nixos.org/0rfy914wb3wj833phfh9cm4wzr2mqvd6.narinfo
https://cache.junco.dev/v4/0rfy914wb3wj833phfh9cm4wzr2mqvd6.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/k13mx5vvhqcpgxwzrvy11slsx86p23d5-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
skipping kvm2-arm64 till https://github.com/kubernetes/minikube/issues/19959 is fixed
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
install: cannot stat 'out/docker-machine-driver-kvm2': No such file or directory</pre>

qemu_full
<pre>https://cache.nixos.org/65wc3gwbmmby2l0vimc9apz9w0bkprgw.narinfo
https://cache.junco.dev/v4/65wc3gwbmmby2l0vimc9apz9w0bkprgw.narinfo
https://cache.nixos.org/jqsfimdxy4i41zqyvds5k430z657qins.narinfo
https://cache.junco.dev/v4/jqsfimdxy4i41zqyvds5k430z657qins.narinfo
https://cache.nixos.org/9yxmb5ls4zlkqf8cvi0vxm51b51q8pf1.narinfo
https://cache.junco.dev/v4/9yxmb5ls4zlkqf8cvi0vxm51b51q8pf1.narinfo
Using udevCheckHook
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/x5sfv4za5k1q1v63q6kqrhmn3a17ll6l-qemu-10.0.3.tar.xz
tar: qemu-10.0.3/linux-user/ppc/target_fcntl.h: Cannot write: No space left on device
tar: qemu-10.0.3/libdecnumber/dpd/decimal64.c: Cannot write: No space left on device
tar: qemu-10.0.3/libdecnumber/dpd/decimal32.c: Cannot write: No space left on device
tar: qemu-10.0.3/fsdev/qemu-fsdev-throttle.h: Cannot write: No space left on device
tar: qemu-10.0.3/fsdev/qemu-fsdev-opts.c: Cannot write: No space left on device
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/x5sfv4za5k1q1v63q6kqrhmn3a17ll6l-qemu-10.0.3.tar.xz</pre>

virt-top
<pre>Running phase: autoreconfPhase
@nix {"action":"setPhase","phase":"autoreconfPhase"}
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
configure.ac:125: warning: macro 'AM_GNU_GETTEXT' not found in library
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/yjr8qvrr9fybza42bx0l815fjsak76s0-autoconf-2.72/bin/autoconf --force
configure.ac:30: warning: The macro 'AC_PROG_CC_STDC' is obsolete.
configure.ac:30: You should run autoupdate.
./lib/autoconf/c.m4:1669: AC_PROG_CC_STDC is expanded from...
configure.ac:30: the top level
configure.ac:125: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/yjr8qvrr9fybza42bx0l815fjsak76s0-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>
