From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: 3.5.1 -> 3.6.0
Date: Sat, 23 Aug 2025 05:30:36 +0000
Message-ID: <435875.c3216291511@nixpkgs.nixlore.dev>
In-Reply-To: <435875@nixpkgs.nixlore.dev>
References: <435875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435875#issuecomment-3216291511
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435875`
Commit: `e27f83ae02c5024cc8221f4be2dfe118c9cf3326`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- virt-top

  :white_check_mark: 64 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- multipass
- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.man
- openvswitch.man
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perlPackages.SysVirt (perl540Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl540Packages.SysVirt.devdoc)
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python312Packages.xen
- python312Packages.xen.boot
- python312Packages.xen.dev
- python312Packages.xen.doc
- python312Packages.xen.man
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.man
- openvswitch.man
- pipework

---

Error logs: `x86_64-linux`

virt-top
<pre>substituteStream() in derivation virt-top-1.1.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'ocaml-dep.sh.in')
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
configure.ac:125: warning: macro 'AM_GNU_GETTEXT' not found in library
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf --force
configure.ac:30: warning: The macro 'AC_PROG_CC_STDC' is obsolete.
configure.ac:30: You should run autoupdate.
./lib/autoconf/c.m4:1669: AC_PROG_CC_STDC is expanded from...
configure.ac:30: the top level
configure.ac:125: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>
