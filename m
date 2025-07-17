From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: guestfs-tools/libguestfs/guestfs
Date: Thu, 17 Jul 2025 15:26:24 +0000
Message-ID: <426129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426129
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Update to nixpkgs commit 9100a4f6bf
2. Try to install `libguestfs` or `guestfs-tools`, which both seem to depend on `python313Packages.guestfs`/`python312Packages.guestfs`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/302984839

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zh7ybaihybknzip49358jcga9pg1jn4b-libguestfs-1.54.1.tar.gz
source root is libguestfs-1.54.1
setting SOURCE_DATE_EPOCH to timestamp 1739895919 of file "libguestfs-1.54.1/po-docs/uk/internal-documentation.pod"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in .
./ruby/run-ruby-tests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./ruby/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./fuse/test-fuse-umount-race.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fuse/test-guestunmount-not-mounted.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fuse/test-docs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./haskell/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./rescue/test-virt-rescue.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./rescue/test-virt-rescue-docs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./rescue/test-virt-rescue-suggest.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./python/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./python/test-pycodestyle.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./python/run-python-tests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./test-data/phony-guests/make-windows-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./test-data/phony-guests/make-coreos-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./test-data/phony-guests/make-guests-all-good.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./test-data/phony-guests/make-fedora-img.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./test-data/phony-guests/make-archlinux-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./test-data/phony-guests/make-ubuntu-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./test-data/phony-guests/make-debian-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./perl/run-perl-tests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./perl/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./perl/examples/create_disk.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./perl/examples/inspect_vm.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./perl/Build.PL.in: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./golang/run-tests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./golang/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./check-mli.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./appliance/make.sh.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./appliance/init: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./fish/test-stringlist.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-reopen.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-remote.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-events.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-d.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-file-attrs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/virt-copy-out: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/virt-tar-out: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-copy.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-add-domain.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/virt-copy-in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-find0.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-a.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-alloc.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-inspect.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-run.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-glob.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-invalid-params.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-docs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/virt-tar-in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-mount-local.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-escapes.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-prep.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-tilde.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-remote-events.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-edit.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-read-file.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-upload-to-dir.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./fish/test-add-uri.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./gobject/run-tests: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./gobject/run-live-tests: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./gobject/run-tests-retvalues: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./ocaml-link.sh.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./lua/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./lua/tests/025-create-flags.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/050-lvcreate.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/027-create-multiple.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/020-create.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/030-config.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/070-optargs.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/015-globals.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/060-readdir.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/900-errors.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/400-progress.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/400-events.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./lua/tests/010-load.lua: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./docs/make-internal-documentation.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./build-aux/config.rpath: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/install-sh: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/config.guess: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/test-driver: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/guestfs-test-driver: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./build-aux/config.sub: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./podwrapper.pl.in: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./podcheck.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./test-tool/test-libguestfs-test-tool-docs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./java/run-java-tests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./java/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./bugs-in-changelog.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./contrib/visualize-alignment/tracetops.ml: interpreter directive changed from "#!/usr/bin/ocamlrun /usr/bin/ocaml" to "/nix/store/7a41wz61jbzd9h2dhr0dvp3f8wb6xs5a-ocaml-5.3.0/bin/ocamlrun /usr/bin/ocaml"
./contrib/windows-icons.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./contrib/autobuild/autobuild.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./ocaml-dep.sh.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./erlang/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./run.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./rust/run-tests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./rust/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./tests/disks/test-qemu-drive-libvirt.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/test-add-drive-with-blocksize.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/disks/test-add-lots-of-disks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/test-max-disks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/test-27-disks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/test-qemu-drive-with-blocksize-libvirt.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/debug-qemu.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/test-qemu-drive.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/disks/test-255-disks.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/xml/rhbz701814.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/yara/test-yara-scan.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-list-filesystems.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-lvm-on-md-device.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-inspect-fstab.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-inspect-fstab-md.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-mdadm.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-list-md-devices.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-partitioned-md-devices.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/md/test-md-and-lvm-devices.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/lvm/test-lvm-filtering.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/lvm/test-lvm-mapping.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/tsk/test-find-inode.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/tsk/test-filesystem-walk.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/tsk/test-download-inode.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/tsk/test-download-blocks.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1001875.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz503169c13.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1091803.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1174551.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz909624.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz557655.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz576879.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz578407.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz602997.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/test-noexec-stack.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/regressions/rhbz690819.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1477623.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz957772.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz563450.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz727178.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1175196.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1054761.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz811649.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz580246.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1011907-1165785.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1930996.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz789960.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz975797.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz563450b.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz1044014.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/regressions/rhbz895904.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/btrfs/test-btrfs-devices.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/btrfs/test-btrfs-replace.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/btrfs/test-btrfs-misc.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/btrfs/test-btrfs-subvolume-default.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/tmpdirs/test-tmpdirs.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/create/test-disk-create.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash"
./tests/ntfs/test-ntfscat.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/ntfs/test-ntfsclone.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/parallel/test-parallel: interpreter directive changed from "#! /bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./tests/mountable/test-mountable-inspect.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/test-functions.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/relative-paths/test-relative-paths.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/gdisk/test-expand-gpt.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/rsync/test-rsync.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/bigdirs/test-big-dirs.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/luks/test-luks-list.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/luks/test-key-option-inspect-luks-on-lvm.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/luks/test-luks.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/luks/test-key-option.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/luks/test-key-option-inspect-lvm-on-luks.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/network/test-network.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/qemu/qemu-snapshot-isolation-add-drive-ro.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/qemu/qemu-liveness.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/qemu/qemu-force-tcg.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/qemu/qemu-snapshot-isolation-qcow2.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/qemu/qemu-snapshot-isolation-add-drive-opts-readonly.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/journal/test-journal.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/nbd/test-nbd.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/disk-labels/test-disk-labels.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/xfs/test-xfs-misc.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/discard/test-discard.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/discard/test-fstrim.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/discard/test-blkdiscard.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/protocol/test-launch-race.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/protocol/test-cancellation-download-librarycancels.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/protocol/test-cancellation-upload-daemoncancels.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/protocol/test-qemudie-killsub.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/protocol/test-qemudie-synch.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/protocol/test-both-ends-cancel.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/protocol/test-qemudie-midcommand.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/relabel/test-relabel.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/syslinux/test-syslinux.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/syslinux/test-extlinux.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./tests/syslinux/test-syslinux.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
./tests/selinux/test-xattrs-fuse.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/selinux/test-xattrs-direct.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/selinux/test-selinux-direct.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/selinux/test-selinux-fuse.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./tests/selinux/run-test.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./tests/events/test-console-debug.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/ds9hpldsni2kdk9khxsx6hjyzw4p4q52-perl-5.40.0/bin/perl"
./libtool-kill-dependency_libs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./ocaml/run-bindtests: interpreter directive changed from "#!/bin/sh -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh -"
./bash/test-complete-in-script.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./php/run-php-tests.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash -"
./php/extension/php-for-tests.sh.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/sh"
applying patch /nix/store/jp30r9bl15x5460ch8hjvl8ki8xmc9s3-libguestfs-syms.patch
patching file lib/Makefile.am
Hunk #1 succeeded at 160 (offset -8 lines).
applying patch /nix/store/xf118cx949mj9g6l788454l8jag3bahd-Revert-perl-Pass-CFLAGS-through-extra_linker_flags.patch
patching file perl/Build.PL.in
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
m4/guestfs-libraries.m4:158: warning: macro 'AM_GNU_GETTEXT' not found in library
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
m4/guestfs-libraries.m4:158: warning: macro 'AM_GNU_GETTEXT' not found in library
autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
m4/guestfs-progs.m4:110: warning: AC_PROG_LEX without either yywrap or noyywrap is obsolete
./lib/autoconf/programs.m4:743: _AC_PROG_LEX is expanded from...
./lib/autoconf/programs.m4:736: AC_PROG_LEX is expanded from...
m4/guestfs-progs.m4:110: the top level
m4/guestfs-c.m4:23: warning: The macro 'AC_PROG_CC_STDC' is obsolete.
m4/guestfs-c.m4:23: You should run autoupdate.
./lib/autoconf/c.m4:1669: AC_PROG_CC_STDC is expanded from...
m4/guestfs-c.m4:23: the top level
configure:18586: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
```

### Additional context

I do have `nixpkgs.cudaSupport` enabled for my computer

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250627.ce34f10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/ydsasd20w9hgm7s46m9525b9cz5ddyrd-source`


### Notify maintainers

@grahamc 
@offlinehacker 
@lukts30

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426129
