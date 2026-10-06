From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Tue, 06 Oct 2026 03:42:10 +0000
Message-ID: <566699.c6008873028@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#issuecomment-6008873028
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566699 --include-pr 570697 --additional-package ovn.tests --additional-package openvswitch.tests`
Commit: `9e81d7e71e7d57d674b776f7ff1330d39e6dc649`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- ovn.tests.system-kernel

  :white_check_mark: 6 tests built:

- openvswitch.tests.default
- openvswitch.tests.incus
- ovn.tests.basic
- ovn.tests.multiple-controllers
- ovn.tests.raft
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

---

ovn.tests.system-kernel
<pre>!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
!!!     machine.succeed(
!!!
!!! RequestedAssertionFailed: command `
!!!     if ! SKIP_UNSTABLE=yes make -C /build/source check-kernel; then
!!!       echo &quot;Some tests failed. Collecting logs for analysis...&quot;
!!!       find /build/source/tests/system-kmod-testsuite.dir -type f \
!!!         -exec echo &quot;==== Contents of {} ====&quot; \; \
!!!         -exec cat {} \;
!!!       exit 1
!!!     fi
!!!     ` failed (exit code 1)
cleanup
kill QemuMachine (pid 45)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14)
machine # [2026-10-06T03:23:42Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-06T03:23:42Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-06T03:23:42Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.13 seconds)</pre>
