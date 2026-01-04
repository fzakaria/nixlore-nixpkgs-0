From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 11.7.0 -> 12.0.0
Date: Sun, 04 Jan 2026 11:37:29 +0000
Message-ID: <454185.c3708006269@nixpkgs.nixlore.dev>
In-Reply-To: <454185@nixpkgs.nixlore.dev>
References: <454185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454185#issuecomment-3708006269
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454185`
Commit: `47f455c55ee7ab65fdcba17d41631072e8517273`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- perl538Packages.SysVirt
- perl540Packages.SysVirt
- rubyPackages_3_5.ruby-libvirt

  :x: 3 packages failed to build:

- libvmi
- libvmi.dev
- libvmi.lib

  :white_check_mark: 41 packages built:

- appvm
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt
- perlPackages.SysVirt
- perlPackages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist

---

Error logs: `x86_64-linux`

libvmi
<pre>If everything is correct, you can now run &#x27;make&#x27; and (optionally)
&#x27;make install&#x27;.  Otherwise, you can run &#x27;./configure&#x27; again.

configurePhase completed in 37 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
make  all-am
make[1]: Entering directory &#x27;/build/source&#x27;
gcc -DHAVE_CONFIG_H -I.  -I./libvmi  -D_FILE_OFFSET_BITS=64 -I/nix/store/ban45c3bx5q791d5sw0dhvakk7yni09s-fuse-2.9.9-dev/include/fuse -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -DFUSE_USE_VERSION=22 -g -O2 -c -o tools/vmifs/vmifs-vmifs.o `test -f &#x27;tools/vmifs/vmifs.c&#x27; || echo &#x27;./&#x27;`tools/vmifs/vmifs.c
tools/vmifs/vmifs.c:129:18: error: initialization of &#x27;void (*)(void *)&#x27; from incompatible pointer type &#x27;void (*)(void)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  129 |     .destroy   = vmifs_destroy,
      |                  ^~~~~~~~~~~~~
tools/vmifs/vmifs.c:129:18: note: (near initialization for &#x27;vmifs_oper.destroy&#x27;)
tools/vmifs/vmifs.c:113:6: note: &#x27;vmifs_destroy&#x27; declared here
  113 | void vmifs_destroy()
      |      ^~~~~~~~~~~~~
make[1]: *** [Makefile:2743: tools/vmifs/vmifs-vmifs.o] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1358: all] Error 2</pre>
