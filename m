From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] openvswitch: 3.6.1 -> 3.6.2
Date: Wed, 18 Feb 2026 17:14:24 +0000
Message-ID: <489828.c3922068146@nixpkgs.nixlore.dev>
In-Reply-To: <489828@nixpkgs.nixlore.dev>
References: <489828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489828#issuecomment-3922068146
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489828 --additional-package openvswitch.tests`
Commit: `0a402633ca55f2c8292cbe0b7720dcd071b8cb93`

---
### `x86_64-linux`

  :white_check_mark: 80 packages built:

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
- libvmi
- libvmi.dev
- libvmi.lib
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt
- openvswitch
- openvswitch-dpdk
- openvswitch-dpdk.dev
- openvswitch-dpdk.lib
- openvswitch-dpdk.man
- openvswitch-dpdk.tools
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.tests.default
- openvswitch.tests.incus
- openvswitch.tools
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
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
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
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

  :x: 1 package failed to build:

- openvswitch.tests.default

  :white_check_mark: 12 packages built:

- openvswitch
- openvswitch.dev
- openvswitch.lib
- openvswitch.man
- openvswitch.tests.incus
- openvswitch.tools
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- pipework

---

Error logs: `aarch64-linux`

openvswitch.tests.default
<pre>node2 # [  133.781857] systemd[1]: Reached target Login Prompts.
node2 # [  133.878730] systemd[1]: Reached target Multi-User System.
node2 # [  134.027663] systemd-networkd[572]: eth1: Gained IPv6LL
node2 # [  134.074323] systemd[1]: Finished Enable Persistent Storage in systemd-networkd.
node2 # [  134.258557] systemd[1]: Startup finished in 28.560s (kernel) + 1min 43.157s (userspace) = 2min 11.718s.
node2 # [  136.847558] (udev-worker)[625]: Network interface NamePolicy= disabled on kernel command line.
node2 # [  136.913008] (udev-worker)[622]: Network interface NamePolicy= disabled on kernel command line.
node2 # [  140.028181] systemd-networkd[572]: eth1: Found matching .network file, based on potentially unpredictable interface name: /etc/systemd/network/40-eth1.network
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 5, in &lt;module&gt;
!!!     node2.wait_for_unit(&quot;ovs-vswitchd.service&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;ovs-vswitchd.service&quot; is inactive and there are no pending jobs
cleanup
kill machine (pid 11)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/jzdlbnr23z8c05w0ss4ck91cwrgs48x0-python3-3.13.11/bin/python3.13)
kill machine (pid 34)
qemu-system-aarch64: terminating on signal 15 from pid 8 (/nix/store/jzdlbnr23z8c05w0ss4ck91cwrgs48x0-python3-3.13.11/bin/python3.13)
kill vlan (pid 9)
(finished: cleanup, in 0.11 seconds)</pre>
