From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 11.7.0 -> 12.0.0
Date: Tue, 20 Jan 2026 10:11:57 +0000
Message-ID: <454185.c3772069350@nixpkgs.nixlore.dev>
In-Reply-To: <454185@nixpkgs.nixlore.dev>
References: <454185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454185#issuecomment-3772069350
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454185`
Commit: `c6e078b511c71354cb3ae922a05aab60b625cede`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- haskellPackages.batchd-libvirt
- haskellPackages.batchd-libvirt.doc
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- htcondor

  :x: 3 packages failed to build:

- libvmi
- libvmi.dev
- libvmi.lib

  :white_check_mark: 47 packages built:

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
- guestfs-tools
- libguestfs (python313Packages.guestfs)
- libguestfs-with-appliance
- libguestfs-with-appliance.guestfsd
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
- nixpkgs-manual
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- perl5Packages.SysVirt
- perl5Packages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rubyPackages.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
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

configurePhase completed in 31 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
make  all-am
make[1]: Entering directory &#x27;/build/source&#x27;
gcc -DHAVE_CONFIG_H -I.  -I./libvmi  -D_FILE_OFFSET_BITS=64 -I/nix/store/ban45c3bx5q791d5sw0dhvakk7yni09s-fuse-2.9.9-dev/include/fuse -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -DFUSE_USE_VERSION=22 -g -O2 -c -o tools/vmifs/vmifs-vmifs.o `test -f &#x27;tools/vmifs/vmifs.c&#x27; || echo &#x27;./&#x27;`tools/vmifs/vmifs.c
tools/vmifs/vmifs.c:129:18: error: initialization of &#x27;void (*)(void *)&#x27; from incompatible pointer type &#x27;void (*)(void)&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  129 |     .destroy   = vmifs_destroy,
      |                  ^~~~~~~~~~~~~
tools/vmifs/vmifs.c:129:18: note: (near initialization for &#x27;vmifs_oper.destroy&#x27;)
tools/vmifs/vmifs.c:113:6: note: &#x27;vmifs_destroy&#x27; declared here
  113 | void vmifs_destroy()
      |      ^~~~~~~~~~~~~
make[1]: *** [Makefile:2743: tools/vmifs/vmifs-vmifs.o] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1358: all] Error 2</pre>
