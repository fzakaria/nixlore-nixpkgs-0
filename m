From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: split out lib, dev, tools to reduce closure size
Date: Tue, 16 Sep 2025 19:13:12 +0000
Message-ID: <443500.c3300017930@nixpkgs.nixlore.dev>
In-Reply-To: <443500@nixpkgs.nixlore.dev>
References: <443500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443500#issuecomment-3300017930
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443500`
Commit: `090c49f381d3d5ce206ed62619f6a5f8461cb968`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mgmt
- multipass

  :white_check_mark: 69 packages built:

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
- minikube
- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.dev
- openvswitch-dpdk.lib
- openvswitch-dpdk.man
- openvswitch-dpdk.tools
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.tools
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
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist
- xen-guest-agent

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.dev
- openvswitch-dpdk.lib
- openvswitch-dpdk.man
- openvswitch-dpdk.tools
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.tools
- pipework

---

Error logs: `x86_64-linux`

mgmt
<pre>substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn't match anything in file './vendor/go.uber.org/zap/Makefile'
substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn't match anything in file './vendor/go.uber.org/multierr/Makefile'
substituteStream() in derivation mgmt-unstable-2022-10-24: WARNING: pattern /usr/bin/env\  doesn't match anything in file './docs/Makefile'
patching script interpreter paths in misc/header.sh
misc/header.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash"
bash: line 1: git: command not found
bash: line 1: git: command not found
Generating: lexer...
Generating: parser...
Generating: interpolation...
Generating: type kind strings...
Generating: funcs...
Building subPackage ./.
# github.com/purpleidea/mgmt/lang/funcs/core
lang/funcs/core/generated_funcs.go:2060:20: undefined: runtime.Bool
lang/funcs/core/generated_funcs.go:2075:20: undefined: runtime.Bytes
lang/funcs/core/generated_funcs.go:2089:20: undefined: runtime.Float64
lang/funcs/core/generated_funcs.go:2102:20: undefined: runtime.Int64
lang/funcs/core/generated_funcs.go:2116:20: undefined: runtime.String
lang/funcs/core/generated_funcs.go:2353:14: undefined: strings.HasPrefixFold</pre>
