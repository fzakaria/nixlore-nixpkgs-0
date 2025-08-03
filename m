From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.7.6 -> 5.8.2
Date: Sun, 03 Aug 2025 02:57:38 +0000
Message-ID: <427106.c3146935585@nixpkgs.nixlore.dev>
In-Reply-To: <427106@nixpkgs.nixlore.dev>
References: <427106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427106#issuecomment-3146935585
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427106`
Commit: `6e57a010e1e23e65063f4f6ca82bd97065876818`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ocamlPackages.ocaml-freestanding

  :x: 8 packages failed to build:

- android-translation-layer
- art-standalone
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- vagrant
- virt-v2v

  :white_check_mark: 60 packages built:

- OVMFFull
- OVMFFull.fd
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- diffoscope
- diffoscope.dist
- diffoscope.man
- goldboot
- guestfs-tools
- kata-runtime
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libubox-wolfssl
- lima
- lxd-lts
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- rpcs3
- simh
- solo5
- solo5.debug
- ustream-ssl-wolfssl
- vde2
- vmctl
- wolfssl
- wolfssl.dev
- wolfssl.doc
- wolfssl.lib

---

Error logs: `x86_64-linux`

virt-v2v
<pre>libtoolize: copying file 'build-aux/ltmain.sh'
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
autoreconf: error: /nix/store/garr3nwr5apsl5nb1v8jn90sp1bz1bl3-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>
