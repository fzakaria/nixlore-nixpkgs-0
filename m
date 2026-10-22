From: "LennyPenny" <LennyPenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.20.29 -> 9.20.30
Date: Thu, 22 Oct 2026 19:20:09 +0000
Message-ID: <576802.c6349266936@nixpkgs.nixlore.dev>
In-Reply-To: <576802@nixpkgs.nixlore.dev>
References: <576802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576802#issuecomment-6349266936
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576802`
Commit: `620ddff3025b3b071a37b9f850206b8a6f93b3d6`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 29 packages failed to build:

- autofs5
- cinnamon
- cinnamon-gsettings-overrides
- cinnamon-screensaver
- freeipa
- librenms
- monitoring-plugins
- nagiosPlugins.check_wmi_plus
- nemo
- nemo-fileroller
- nemo-preview
- nemo-python
- nemo-seahorse
- nemo-with-extensions
- nixosTests.simple-container
- nixosTests.simple-vm
- pix
- python313Packages.sss
- python314Packages.sss
- sssd
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- themechanger
- timeshift-minimal
- warpinator
- xfce4-settings
- xreader

  :white_check_mark: 31 packages built:

- acme-sh
- asn
- bash-snippets
- bind (dnsutils, host)
- cinnamon-session
- dig
- dwm-status
- hw-probe
- hypnotix
- inxi
- lbd
- nagiosPlugins.check_ssl_cert
- nsdiff (perl5Packages.nsdiff, perlPackages.nsdiff)
- pihole
- pihole-web
- python313Packages.pydig
- python313Packages.python-xapp
- python314Packages.pydig
- python314Packages.python-xapp
- sticky
- testssl
- timeshift
- timeshift-unwrapped
- twa
- wsl-vpnkit
- xapp
- xapp-thumbnailers
- xdg-desktop-portal-xapp
- xed-editor
- xepub
- xviewer

---

Error logs: `x86_64-linux`

monitoring-plugins
<pre>checking whether &lt;limits.h&gt; defines MIN and MAX... no
checking whether &lt;sys/param.h&gt; defines MIN and MAX... yes
checking whether time_t is signed... yes
checking whether alarm is declared... yes
checking for working mktime... yes
checking for O_CLOEXEC... yes
checking for promoted mode_t type... mode_t
checking whether setenv is declared... yes
checking for search.h... yes
checking for tsearch... yes
checking whether snprintf returns a byte count as in C99... yes
checking whether snprintf is declared... yes
checking for library containing setsockopt... none needed
checking whether fcloseall is declared... yes
checking which flavor of printf attribute matches inttypes macros... system
checking whether ecvt is declared... yes
checking whether fcvt is declared... yes
checking whether gcvt is declared... yes
checking for strcasestr... yes
checking whether strcasestr works... </pre>

nemo
<pre>Running custom install script &#x27;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 /build/source/install-scripts/meson_update_icon_cache.py&#x27;
Updating gtk icon cache... /nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/share/icons/hicolor
gtk-update-icon-cache: Cache file created successfully.
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Removing /nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/share/icons/hicolor/icon-theme.cache
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
Moving /nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/share/gir-1.0 to /nix/store/f30by2vf2hmkvx75safsd21c5y14gmvx-nemo-6.6.4-dev/share/gir-1.0
Moving /nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/lib/pkgconfig to /nix/store/f30by2vf2hmkvx75safsd21c5y14gmvx-nemo-6.6.4-dev/lib/pkgconfig
Patching &#x27;/nix/store/f30by2vf2hmkvx75safsd21c5y14gmvx-nemo-6.6.4-dev/lib/pkgconfig/libnemo-extension.pc&#x27; includedir to output /nix/store/f30by2vf2hmkvx75safsd21c5y14gmvx-nemo-6.6.4-dev
Wrapping program &#x27;/nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/bin/nemo&#x27;
Wrapping program &#x27;/nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/bin/nemo-desktop&#x27;
Wrapping program &#x27;/nix/store/ajj84d6wq3rljz5h0cg2plsq1sq4sl9y-nemo-6.6.4/bin/nemo-autorun-software&#x27;</pre>

nixosTests.simple-vm
<pre>machine # [    3.667667] systemd[1]: Finished Load Kernel Modules.
machine # [    3.690824] systemd[1]: Finished Create Static Device Nodes in /dev gracefully.
machine # [    3.712898] systemd[1]: Starting Apply Kernel Variables...
machine # [    3.741991] systemd[1]: Starting Create Static Device Nodes in /dev...
machine # [    3.845698] systemd[1]: Finished Apply Kernel Variables.
machine # [    3.877693] systemd[1]: Finished Create Static Device Nodes in /dev.
machine # [    3.887983] systemd[1]: Reached target Preparation for Local File Systems.
machine # [    3.907575] systemd[1]: Reached target Local File Systems.
machine # [    3.928494] systemd[1]: Starting Rule-based Manager for Device Events and Files...
machine # [    3.391176] systemd-modules-load[67]: Inserted module &#x27;dm_mod&#x27;
machine # [    3.398253] systemd-modules-load[67]: Inserted module &#x27;virtio_balloon&#x27;
machine # [    3.401892] systemd-modules-load[67]: Inserted module &#x27;virtio_gpu&#x27;
machine # [    3.976999] systemd[1]: Started Journal Service.
machine # [    3.487407] systemd[1]: Starting Create System Files and Directories...
machine # [    3.554829] systemd[1]: Finished Create System Files and Directories.
machine # [    3.568094] systemd-udevd[73]: Using default interface naming scheme &#x27;v261&#x27;.
machine # [    3.613111] systemd[1]: Started Rule-based Manager for Device Events and Files.
machine # [    3.660182] systemd[1]: Finished Coldplug All udev Devices.
machine # [    3.662822] systemd[1]: Reached target System Initialization.
machine # [    3.667127] systemd[1]: Reached target Basic System.</pre>

pix
<pre>[203/689] Compiling C object pix/pix.p/gth-color-scale.c.o
[204/689] Compiling C object pix/pix.p/gth-file-chooser-dialog.c.o
[205/689] Compiling C object pix/pix.p/gth-async-task.c.o
[206/689] Compiling C object pix/pix.p/gth-file-details.c.o
[207/689] Compiling C object pix/pix.p/gth-file-comment.c.o
[208/689] Compiling C object pix/pix.p/gth-file-selection.c.o
[209/689] Compiling C object pix/pix.p/gth-file-data.c.o
[210/689] Compiling C object pix/pix.p/gth-extensions.c.o
[211/689] Compiling C object pix/pix.p/gth-file-selection-info.c.o
[212/689] Compiling C object pix/pix.p/gth-file-tool.c.o
[213/689] Compiling C object pix/pix.p/gth-file-source-vfs.c.o
[214/689] Compiling C object pix/pix.p/gth-file-list.c.o
[215/689] Compiling C object pix/pix.p/gth-file-properties.c.o
[216/689] Compiling C object pix/pix.p/gth-file-view.c.o
[217/689] Compiling C object pix/pix.p/gth-file-source.c.o
[218/689] Linking target extensions/importer/libimporter.so
[219/689] Compiling C object pix/pix.p/gth-hook.c.o
[220/689] Compiling C object pix/pix.p/gth-filter.c.o
[221/689] Compiling C object pix/pix.p/gth-filterbar.c.o
[222/689] Compiling C object pix/pix.p/gth-filter-file.c.o</pre>

sssd
<pre>checking for keyutils.h... yes
checking for add_key in -lkeyutils... yes
checking for krad.h... yes
checking for krad_packet_get_attr in -lkrad... yes
checking for krb5-config... /nix/store/36jqif7m8jgnk14zaxzs6fl9lknjch8w-krb5-1.22.2-dev/bin/krb5-config
checking for supported MIT krb5 version... yes
checking for cifsidmap.h... yes
checking for sigprocmask... yes
checking for sigblock... yes
checking for sigaction... yes
checking for getpgrp... yes
checking for prctl... yes
checking for procctl... no
checking for NDR_NBT... yes
checking for NDR_KRB5PAC... yes
checking for SMBCLIENT... yes
checking for SAMBA_UTIL... yes
checking Samba&#x27;s idmap library... found: idmap-private-samba
checking Samba&#x27;s idmap plugin interface version... idmap test result is: 6
configure: Samba&#x27;s idmap interface version: 6</pre>

tests.testers.lycheeLinkCheck.network
<pre>client # [    3.319377] systemd[1]: Started Dispatch Password Requests to Console Directory Watch.
client # [    3.322618] systemd[1]: Expecting device /dev/disk/by-label/nixos...
client # [    3.327655] systemd[1]: Reached target Path Units.
client # [    3.330387] systemd[1]: Reached target Slice Units.
client # [    3.333355] systemd[1]: Reached target Swaps.
client # [    3.338324] systemd[1]: Reached target Timer Units.
client # [    3.342709] systemd[1]: Listening on D-Bus System Message Bus Socket.
client # [    3.348769] systemd[1]: Listening on Journal Socket (/dev/log).
example # [    3.274425] systemd[1]: Finished Create List of Static Device Nodes.
client # [    3.353238] systemd[1]: Listening on Journal Sockets.
client # [    3.375023] systemd[1]: Listening on udev Kernel Socket.
client # [    3.380651] systemd[1]: Listening on udev Varlink Socket.
client # [    3.386047] systemd[1]: Reached target Socket Units.
client # [    3.388865] systemd[1]: Starting Create List of Static Device Nodes...
example # [    3.296143] systemd[1]: modprobe@configfs.service: Deactivated successfully.
example # [    3.306725] systemd-journald[65]: Collecting audit messages is disabled.
client # [    3.402243] systemd[1]: Starting Load Kernel Module configfs...
example # [    3.324428] systemd[1]: Finished Load Kernel Module configfs.
client # [    3.443134] systemd[1]: Starting Journal Service...
example # [    3.352420] systemd[1]: Kernel Configuration File System skipped, unmet condition check ConditionPathExists=/sys/kernel/config</pre>

timeshift-minimal
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: gappsWrapperArgsHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;gappsWrapperArgsHook&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: dropIconThemeCache
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;dropIconThemeCache&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
&lt;stdin&gt;: In function &#x27;main&#x27;:
&lt;stdin&gt;:61:6: error: #error --prefix PATH would introduce an empty PATH-like segment (empty, or a leading/trailing/doubled `:`). This is interpreted as &quot;search the current directory&quot; by shells, execvp() and the dynamic linker, see https:</pre>

warpinator
<pre>./src/grpcio-1.73.1/third_party/re2/benchlog/benchplot.py: interpreter directive changed from &quot;#!/usr/bin/env python&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python&quot;
./src/grpcio-1.73.1/third_party/re2/re2/make_unicode_casefold.py: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python3&quot;
./src/grpcio-1.73.1/third_party/re2/re2/make_unicode_groups.py: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python3&quot;
./src/grpcio-1.73.1/third_party/upb/upb/bazel/amalgamate.py: interpreter directive changed from &quot;#!/usr/bin/python&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python&quot;
./src/protobuf-6.31.1/build_script.py: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python3&quot;
./src/zeroconf-0.147.0/build_script.py: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python3&quot;
./test-prefs: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python3&quot;
./testing/testrun: interpreter directive changed from &quot;#!/usr/bin/python3&quot; to &quot;/nix/store/0kwk8s8w0jirawxsxmyf72niqyf7m96a-python3-3.14.8-env/bin/python3&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
mesonConfigurePhase flags: --prefix=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5 --libdir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/lib --libexecdir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/libexec --bindir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/bin --sbindir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/sbin --includedir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/include --mandir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/share/man --infodir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/share/info --localedir=/nix/store/sdzf9zfm2lrwa5zxippvy22yp3xk324h-warpinator-2.0.5/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dbundle-grpc=false -Dbundle-zeroconf=false
The Meson build system
Version: 1.12.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: warpinator
Project version: 2.0.5</pre>

xfce4-settings
<pre>checking if gcc supports -Wpointer-arith... yes
checking if gcc supports -Wcast-align... yes
checking if gcc supports -Wformat... yes
checking if gcc supports -Wformat-security... yes
checking if gcc supports -Wformat-y2k... yes
checking if gcc supports -Winit-self... yes
checking if gcc supports -Wmissing-include-dirs... yes
checking if gcc supports -Wundef... yes
checking if gcc supports -Wredundant-decls... yes
checking if gcc supports -Wshadow... yes
checking whether ld -m elf_x86_64 accepts --as-needed... yes
checking whether ld -m elf_x86_64 accepts -O1... yes
checking PLATFORM_CPPFLAGS...
checking PLATFORM_CFLAGS...
checking PLATFORM_LDFLAGS...
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating po/Makefile.in
config.status: creating protocols/Makefile</pre>

xreader
<pre>shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/libxreaderview.so.3.0.0
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libpdfdocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libpsdocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libdjvudocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libtiffdocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libpixbufdocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libcomicsdocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib/xreader/3/backends/libxpsdocument.so
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin/.xreader-thumbnailer-wrapped
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin/xreader-thumbnailer
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin/.xreader-previewer-wrapped
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin/xreader-previewer
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin/.xreader-wrapped
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin/xreader
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/libexec/.xreaderd-wrapped
shrinking /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/libexec/xreaderd
checking for references to /build/ in /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9...
gzipping man pages under /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/share/man/
patching script interpreter paths in /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9
stripping (with command strip and flags -S -p) in /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/lib /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/libexec /nix/store/4bjzl54mlvkd7lf7sbdbib0pv3vgpz3j-xreader-4.6.9/bin</pre>
