From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Sun, 11 Oct 2026 02:21:17 +0000
Message-ID: <566699.c6104569286@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#issuecomment-6104569286
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566699 --additional-package openvswitch.tests --additional-package ovn.tests`
Commit: `841d8bcd99579d14f2aa79486f185924b2dec4b2`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 tests built:

- openvswitch.tests.default
- openvswitch.tests.incus
- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft
- ovn.tests.system-kernel
- ovn.tests.system-userspace

  :white_check_mark: 39 packages built:

- appvm
- collectd
- diffoscope
- field-monitor
- gnome-boxes
- kraft
- libguestfs (python314Packages.guestfs)
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libvmi
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- openvswitch
- openvswitch-dpdk
- ovn
- perlPackages.SysVirt (perl5Packages.SysVirt)
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-v2v
- virt-viewer
- virtnbdbackup
- xen-guest-agent

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 tests built:

- openvswitch.tests.default
- openvswitch.tests.incus
- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft
- ovn.tests.system-kernel
- ovn.tests.system-userspace

  :white_check_mark: 4 packages built:

- openvswitch
- openvswitch-dpdk
- ovn
- pipework

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- ovn.tests.system-kernel
- ovn.tests.system-userspace

  :white_check_mark: 4 tests built:

- openvswitch.tests.default
- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft
