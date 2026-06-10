From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: patch with XSAs 490 through 494
Date: Wed, 10 Jun 2026 15:01:00 +0000
Message-ID: <529926.r4469083816@nixpkgs.nixlore.dev>
In-Reply-To: <529926@nixpkgs.nixlore.dev>
References: <529926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529926#pullrequestreview-4469083816
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, tests succeed.
The build failure I'm seeing is caused by the bad environment I'm using, not by the change.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529926 --additional-package xen.tests`
Commit: `c8ec62ac39407e46ff9c97a28983455dce1837ad`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- diffoscope
- vagrant

  :white_check_mark: 34 packages built:

- appvm
- collectd
- fdroidserver
- field-monitor
- gnome-boxes
- kraft
- libguestfs (python313Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- xen (python313Packages.xen)
- python314Packages.guestfs
- python314Packages.libvirt
- python314Packages.xen
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- xen-guest-agent
- xen.tests.pkg-config

---

vagrant
<pre>shrinking /nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/lib/ruby/gems/3.4.0/gems/vagrant-2.4.9/lib/vagrant/vagrant_ssl.so
checking for references to /build/ in /nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9...
patching script interpreter paths in /nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9
/nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/lib/ruby/gems/3.4.0/gems/vagrant-2.4.9/scripts/website_push_www.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
/nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/lib/ruby/gems/3.4.0/gems/vagrant-2.4.9/scripts/sign.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
/nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/lib/ruby/gems/3.4.0/gems/vagrant-2.4.9/bin/vagrant: interpreter directive changed from &quot;#!/usr/bin/env ruby&quot; to &quot;/nix/store/lkrkc1fxj9yr3ghsxp7nq30c2hxn9z0k-ruby-3.4.9/bin/ruby&quot;
/nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/lib/ruby/gems/3.4.0/gems/vagrant-2.4.9/plugins/hosts/darwin/scripts/install_virtualbox.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash&quot;
stripping (with command strip and flags -S -p) in  /nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/lib /nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/bin
making symlink relative: /nix/store/rz2bvn80g3sfimvz4am9h9qcnpfkmzz9-vagrant-2.4.9/nix-support/gem-meta/spec
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Vagrant failed to initialize at a very early stage:

Vagrant is unable to use the VirtualBox provider from the Windows Subsystem for
Linux without access to the Windows environment. Enabling this access must be
done with caution and an understanding of the implications. For more information
on enabling Windows access and using VirtualBox from the Windows Subsystem for
Linux, please refer to the Vagrant documentation:

  https://www.vagrantup.com/docs/other/wsl.html</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
