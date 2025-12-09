From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libnet: move library to $out
Date: Tue, 09 Dec 2025 16:51:22 +0000
Message-ID: <469339.c3633251740@nixpkgs.nixlore.dev>
In-Reply-To: <469339@nixpkgs.nixlore.dev>
References: <469339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469339#issuecomment-3633251740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469339`
Commit: `e9d6223ec5dba5c651daee589af29cdf133bbcd7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sslsplit
- yersinia

  :white_check_mark: 49 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-builder.dist (python313Packages.ansible-builder.dist)
- ansible-navigator
- ansible-navigator.dist
- apx
- apx-gui
- arping
- arpoison
- buildah
- buildah.man
- cri-o
- cri-o.man
- criu
- criu.dev
- criu.man
- crun
- dsniff
- ettercap
- firewalk
- gvm-libs
- hci
- hercules-ci-agent
- krunvm
- libnet
- libnet.dev
- libnids
- netdiscover
- netsniff-ng
- openvas-scanner
- out-of-tree
- podman
- podman-desktop
- podman.man
- postgresql14Packages.pg-gvm
- postgresql15Packages.pg-gvm
- postgresql16Packages.pg-gvm
- postgresqlPackages.pg-gvm (postgresql17Packages.pg-gvm)
- postgresql18Packages.pg-gvm
- python312Packages.ansible-builder
- python312Packages.ansible-builder.dist
- ramalama
- ramalama.dist
- rsyslog
- sh4d0wup
- ssldump
- suricata
- syslogng
- syslogng.man
- tcptraceroute

---

Error logs: `x86_64-linux`

sslsplit
<pre>copying path &#x27;/nix/store/admc0r7rsfh685rypw3n55k5pi3472w9-fix-openssl-3-build.patch&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/h3zv5msb3yn8zq3865rn9lr2gg53ax1k-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/h3zv5msb3yn8zq3865rn9lr2gg53ax1k-source
source root is source
Running phase: patchPhase
applying patch /nix/store/admc0r7rsfh685rypw3n55k5pi3472w9-fix-openssl-3-build.patch
patching file GNUmakefile
patching file pxyconn.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=\$\(out\) OPENSSL_BASE=/nix/store/ydrckgnllgg8nmhdwni81h7xhcpnrlhd-openssl-3.6.0-dev LIBEVENT_BASE=/nix/store/cmzp441alwf18kbz3j0b6kjgbgclbcd1-libevent-2.1.12-dev LIBPCAP_BASE=/nix/store/6hw4aym42f8xfnr6qgn5yss2l15rdn52-libpcap-1.10.5 LIBNET_BASE=/nix/store/3ldryhf67cjf61xsvzcfm327lzqcpmwv-libnet-1.3
GNUmakefile:213: pkg-config not found - guessing paths/flags for dependencies
GNUmakefile:346: *** dependency &#x27;libnet&#x27; not found; install it or point LIBNET_BASE to base path.  Stop.</pre>

yersinia
<pre>checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/time.h... yes
checking for grep that handles long lines and -e... /nix/store/x3zjxxz8m4ki88axp0gn8q8m6bldybba-gnugrep-3.12/bin/grep
checking for egrep... /nix/store/x3zjxxz8m4ki88axp0gn8q8m6bldybba-gnugrep-3.12/bin/grep -E
checking for makedepend... no
checking if unaligned accesses fail... no
checking for main in -lsocket... no
checking for main in -lresolv... yes
checking for main in -lnsl... no
checking for main in -lrt... yes
checking for a complete set of pcap headers... found /nix/store/6hw4aym42f8xfnr6qgn5yss2l15rdn52-libpcap-1.10.5/include
checking for pcap_lib_version in -lpcap... yes
checking for pcap_dump_flush in -lpcap... yes
checking for BPF device sending support... checking for a complete set of libnet headers... no
!!! couldn&#x27;t find a complete set of libnet headers
Running phase: buildPhase
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash LDFLAGS=-lncurses
make: *** No targets specified and no makefile found.  Stop.</pre>
