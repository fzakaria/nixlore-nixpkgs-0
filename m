From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Tue, 09 Dec 2025 12:13:49 +0000
Message-ID: <467914.c3631946897@nixpkgs.nixlore.dev>
In-Reply-To: <467914@nixpkgs.nixlore.dev>
References: <467914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467914#issuecomment-3631946897
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467914`
Commit: [`628a8681027bd52d576a27b8ab5ec670223023b4`](https://github.com/NixOS/nixpkgs/commit/628a8681027bd52d576a27b8ab5ec670223023b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/628a8681027bd52d576a27b8ab5ec670223023b4..pull/467914/head))
Merge: [`462d9ded4d1c400676f22a527f7a523af2ef7e68`](https://github.com/NixOS/nixpkgs/commit/462d9ded4d1c400676f22a527f7a523af2ef7e68)

Logs: https://github.com/lzcunt/nixpkgs-review-gha/actions/runs/20062457197

---
### `x86_64-linux`

  :x: 70 packages failed to build:

- appvm
- bootiso
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- distrobuilder
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- gnome-boxes
- ipxe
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
- mgmt
- minikube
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
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_3_5.ruby-libvirt
- solo5
- solo5.debug
- syslinux
- unetbootin
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- wimlib
- woeusb
- xen-guest-agent

  :white_check_mark: 30 packages built:

- efitools
- fwupd
- fwupd-efi
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnome-software
- gnu-efi
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- sbsigntool

---

Error logs: `x86_64-linux`

syslinux
<pre>ld -T /build/source/efi/x86_64/syslinux.ld -Bsymbolic -pie -nostdlib -znocombreloc -L/nix/store/7y15vfdsvh27s93l5i1fvkxrjzasagwc-gnu-efi-4.0.3/lib/ --hash-style=gnu -m elf_x86_64 /nix/store/7y15vfdsvh27s93l5i1fvkxrjzasagwc-gnu-efi-4.0.3/lib//crt0-efi-x86_64.o -E -zmuldefs --strip-debug -o syslinux.so adv.o console.o derivative.o diskio.o fio.o main.o mem.o pxe.o tcp.o udp.o vesa.o /build/source/efi64/core/codepage.o x86_64/linux.o /build/source/efi64/efi/../core/call16.o /build/source/efi64/efi/../core/cleanup.o /build/source/efi64/efi/../core/conio.o /build/source/efi64/efi/../core/console.o /build/source/efi64/efi/../core/debug.o /build/source/efi64/efi/../core/dmi.o /build/source/efi64/efi/../core/elflink/load_env32.o /build/source/efi64/efi/../core/errno.o /build/source/efi64/efi/../core/font.o /build/source/efi64/efi/../core/fs/btrfs/btrfs.o /build/source/efi64/efi/../core/fs/cache.o /build/source/efi64/efi/../core/fs/chdir.o /build/source/efi64/efi/../core/fs/diskio.o /build/source/efi64/efi/../core/fs/ext2/bmap.o /build/source/efi64/efi/../core/fs/ext2/ext2.o /build/source/efi64/efi/../core/fs/fat/fat.o /build/source/efi64/efi/../core/fs/fs.o /build/source/efi64/efi/../core/fs/getcwd.o /build/source/efi64/efi/../core/fs/getfssec.o /build/source/efi64/efi/../core/fs/iso9660/iso9660.o /build/source/efi64/efi/../core/fs/iso9660/susp_rr.o /build/source/efi64/efi/../core/fs/lib/chdir.o /build/source/efi64/efi/../core/fs/lib/close.o /build/source/efi64/efi/../core/fs/lib/loadconfig.o /build/source/efi64/efi/../core/fs/lib/mangle.o /build/source/efi64/efi/../core/fs/lib/searchconfig.o /build/source/efi64/efi/../core/fs/nonextextent.o /build/source/efi64/efi/../core/fs/ntfs/ntfs.o /build/source/efi64/efi/../core/fs/readdir.o /build/source/efi64/efi/../core/fs/ufs/bmap.o /build/source/efi64/efi/../core/fs/ufs/ufs.o /build/source/efi64/efi/../core/fs/xfs/xfs.o /build/source/efi64/efi/../core/fs/xfs/xfs_dinode.o /build/source/efi64/efi/../core/fs/xfs/xfs_dir2.o /build/source/efi64/efi/../core/fs/xfs/xfs_readdir.o /build/source/efi64/efi/../core/graphics.o /build/source/efi64/efi/../core/idle.o /build/source/efi64/efi/../core/init.o /build/source/efi64/efi/../core/kaboom.o /build/source/efi64/efi/../core/mem/free.o /build/source/efi64/efi/../core/mem/init.o /build/source/efi64/efi/../core/mem/malloc.o /build/source/efi64/efi/../core/path.o /build/source/efi64/efi/../core/pmapi.o /build/source/efi64/efi/../core/rllpack.o /build/source/efi64/efi/../core/serirq.o /build/source/efi64/efi/../core/sysappend.o /build/source/efi64/efi/../core/writehex.o /build/source/efi64/efi/../core/writestr.o /build/source/efi64/efi/../core/fs/pxe/pxe.o /build/source/efi64/efi/../core/fs/pxe/tftp.o /build/source/efi64/efi/../core/fs/pxe/urlparse.o /build/source/efi64/efi/../core/fs/pxe/dhcp_option.o /build/source/efi64/efi/../core/fs/pxe/ftp.o /build/source/efi64/efi/../core/fs/pxe/ftp_readdir.o /build/source/efi64/efi/../core/fs/pxe/http.o /build/source/efi64/efi/../core/fs/pxe/http_readdir.o /build/source/efi64/com32/lib/memcmp.o /build/source/efi64/com32/lib/printf.o /build/source/efi64/com32/lib/strncmp.o /build/source/efi64/com32/lib/vfprintf.o /build/source/efi64/com32/lib/strlen.o /build/source/efi64/com32/lib/vsnprintf.o /build/source/efi64/com32/lib/snprintf.o /build/source/efi64/com32/lib/stpcpy.o /build/source/efi64/com32/lib/strcmp.o /build/source/efi64/com32/lib/strdup.o /build/source/efi64/com32/lib/strcpy.o /build/source/efi64/com32/lib/strncpy.o /build/source/efi64/com32/lib/fopen.o /build/source/efi64/com32/lib/fread.o /build/source/efi64/com32/lib/fread2.o /build/source/efi64/com32/lib/puts.o /build/source/efi64/com32/lib/strtoul.o /build/source/efi64/com32/lib/strntoumax.o /build/source/efi64/com32/lib/strcasecmp.o /build/source/efi64/com32/lib/sprintf.o /build/source/efi64/com32/lib/strlcat.o /build/source/efi64/com32/lib/strchr.o /build/source/efi64/com32/lib/strlcpy.o /build/source/efi64/com32/lib/strncasecmp.o /build/source/efi64/com32/lib/ctypes.o /build/source/efi64/com32/lib/fputs.o /build/source/efi64/com32/lib/fwrite2.o /build/source/efi64/com32/lib/fwrite.o /build/source/efi64/com32/lib/fgetc.o /build/source/efi64/com32/lib/fclose.o /build/source/efi64/com32/lib/lmalloc.o /build/source/efi64/com32/lib/sys/err_read.o /build/source/efi64/com32/lib/sys/err_write.o /build/source/efi64/com32/lib/sys/null_read.o /build/source/efi64/com32/lib/sys/stdcon_write.o /build/source/efi64/com32/lib/syslinux/memscan.o /build/source/efi64/com32/lib/strrchr.o /build/source/efi64/com32/lib/strcat.o /build/source/efi64/com32/lib/syslinux/debug.o /build/source/efi64/com32/lib/sys/intcall.o /build/source/efi64/com32/lib/sys/farcall.o /build/source/efi64/com32/lib/sys/cfarcall.o /build/source/efi64/com32/lib/sys/zeroregs.o /build/source/efi64/com32/lib/sys/argv.o /build/source/efi64/com32/lib/sys/sleep.o /build/source/efi64/com32/lib/sys/fileinfo.o /build/source/efi64/com32/lib/sys/opendev.o /build/source/efi64/com32/lib/sys/read.o /build/source/efi64/com32/lib/sys/write.o /build/source/efi64/com32/lib/sys/ftell.o /build/source/efi64/com32/lib/sys/close.o /build/source/efi64/com32/lib/sys/open.o /build/source/efi64/com32/lib/sys/fileread.o /build/source/efi64/com32/lib/sys/fileclose.o /build/source/efi64/com32/lib/sys/openmem.o /build/source/efi64/com32/lib/sys/isatty.o /build/source/efi64/com32/lib/sys/fstat.o /build/source/efi64/com32/lib/dprintf.o /build/source/efi64/com32/lib/vdprintf.o /build/source/efi64/com32/lib/syslinux/idle.o /build/source/efi64/com32/lib/exit.o /build/source/efi64/com32/lib/sys/module/common.o /build/source/efi64/com32/lib/sys/module/x86_64/elf_module.o /build/source/efi64/com32/lib/sys/module/elfutils.o /build/source/efi64/com32/lib/sys/module/exec.o /build/source/efi64/com32/lib/sys/module/elf_module.o /nix/store/7y15vfdsvh27s93l5i1fvkxrjzasagwc-gnu-efi-4.0.3/lib/libefi.a -lgnuefi -lefi
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: warning: x86_64/linux.o: missing .note.GNU-stack section implies executable stack
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: warning: syslinux.so has a LOAD segment with RWX permissions
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /build/source/efi64/efi/../core/elflink/load_env32.o: in function `start_ldlinux&#x27;:
/build/source/core/elflink/load_env32.c:131:(.text+0xe3): undefined reference to `longjmp&#x27;
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /build/source/core/elflink/load_env32.c:133:(.text+0xef): undefined reference to `setjmp&#x27;
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /build/source/efi64/com32/lib/exit.o: in function `_exit&#x27;:
/build/source/com32/lib/exit.c:57:(.text+0x1b): undefined reference to `longjmp&#x27;
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: /build/source/efi64/com32/lib/sys/module/exec.o: in function `spawn_load&#x27;:
/build/source/com32/lib/sys/module/exec.c:206:(.text+0x196): undefined reference to `setjmp&#x27;
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: warning: .init_array section has zero size
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: warning: .fini_array section has zero size
make[3]: *** [/build/source/efi/Makefile:74: syslinux.so] Error 1
make[3]: Leaving directory &#x27;/build/source/efi64/efi&#x27;
make[2]: *** [/build/source/Makefile:288: efi] Error 2
make[2]: Leaving directory &#x27;/build/source/efi64&#x27;
make[1]: *** [/build/source/Makefile:272: efi64] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:102: bios] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- efitools
- fwupd
- fwupd-efi
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-firmware
- gnu-efi
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- sbsigntool

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
