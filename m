From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: virt-v2v
Date: Fri, 01 Aug 2025 19:32:08 +0000
Message-ID: <430199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430199
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build virt-v2v.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303741581

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cbn855lvgqwr4ql5cqbspv0rq91gmdwa-virt-v2v-2.6.0.tar.gz
source root is virt-v2v-2.6.0
setting SOURCE_DATE_EPOCH to timestamp 1728393869 of file "virt-v2v-2.6.0/po-docs/uk/virt-v2v-release-notes-2.0.pod"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in .
./docs/test-v2v-docs.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./bash/test-complete-in-script.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/rhbz1232192.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-windows-conversion.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-virtio-win-iso.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-trim.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-sound.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-conversion-of.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-print-source.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-on-option.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-of-option.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-oa-option-raw.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-oa-option-qcow2.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-vdsm-options.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-vdsm-oo-query.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-rhv-upload-oo-query.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-rhv-upload.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-rhv.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-qemu.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-openstack.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-null.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-local-qcow2-compressed.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-libvirt.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-kubevirt-windows.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-kubevirt-fedora.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-o-glance.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-networks-and-bridges.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-mac.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-machine-readable.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-it-vddk-io-query.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-inspector.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-block-driver.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-in-place.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-vmx.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-two-disks.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-tar.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-subfolders.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-snapshots.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-invalid-manifest2.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-invalid-manifest1.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-gz.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-good-checksums.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-formats.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-directory.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-bad-sha256.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-bad-sha1.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-ova-as-root.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-i-disk.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-floppy.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-fedora-md-conversion.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-fedora-lvm-on-luks-conversion.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-fedora-luks-on-lvm-conversion.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-fedora-btrfs-conversion.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-fedora-conversion.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-customize.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-cdrom.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./tests/test-v2v-bad-networks-and-bridges.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./output/test-v2v-python-syntax.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./output/embed.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./test-data/phony-guests/make-guests-all-good.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/49rng2j1jbdr3jvgci5x6pv15lam6ysx-perl-5.40.0/bin/perl"
./test-data/phony-guests/make-windows-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./test-data/phony-guests/make-coreos-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./test-data/phony-guests/make-archlinux-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./test-data/phony-guests/make-ubuntu-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./test-data/phony-guests/make-fedora-img.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/49rng2j1jbdr3jvgci5x6pv15lam6ysx-perl-5.40.0/bin/perl"
./test-data/phony-guests/make-debian-img.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./podcheck.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/49rng2j1jbdr3jvgci5x6pv15lam6ysx-perl-5.40.0/bin/perl"
./ocaml-link.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./check-mli.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./bugs-in-changelog.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./run.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./podwrapper.pl.in: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/49rng2j1jbdr3jvgci5x6pv15lam6ysx-perl-5.40.0/bin/perl"
./ocaml-link.sh.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./ocaml-dep.sh.in: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./common/mlcustomize/test-selinuxrelabel.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./common/mlcustomize/test-firstboot.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./common/mltools/test-tools-messages.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./common/mltools/test-machine-readable.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./common/mltools/test-getopt.sh: interpreter directive changed from "#!/bin/bash -" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -"
./build-aux/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/test-driver: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/install-sh: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/config.sub: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/config.rpath: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/config.guess: interpreter directive changed from "#!/usr/bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
./build-aux/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/sh"
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
m4/guestfs-libraries.m4:77: warning: macro 'AM_GNU_GETTEXT' not found in library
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
m4/guestfs-libraries.m4:77: warning: macro 'AM_GNU_GETTEXT' not found in library
autoreconf: running: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf --force
m4/guestfs-c.m4:23: warning: The macro 'AC_PROG_CC_STDC' is obsolete.
m4/guestfs-c.m4:23: You should run autoupdate.
./lib/autoconf/c.m4:1669: AC_PROG_CC_STDC is expanded from...
m4/guestfs-c.m4:23: the top level
configure:16184: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf failed with exit status: 1
```

### Additional context

I notice the latest version of virt-v2v (2.9.2) fixes this problem upstream, so this should probably be resolved by simply upgrading to that version.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11pre836203.dc9637876d0d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lrh1zkf42ppxg7pfpd7pl924g1yf6an7-nixos/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/430199
