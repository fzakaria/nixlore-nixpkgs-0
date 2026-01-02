From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: 4.99.5 -> 4.99.6
Date: Fri, 02 Jan 2026 21:15:20 +0000
Message-ID: <475591.c3706238160@nixpkgs.nixlore.dev>
In-Reply-To: <475591@nixpkgs.nixlore.dev>
References: <475591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475591#issuecomment-3706238160
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475591`
Commit: `6bafca964df5c0fe6e22d190831a04551d35b93a`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- haskellPackages.batchd-libvirt
- haskellPackages.batchd-libvirt.doc
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- htcondor

  :x: 79 packages failed to build:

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
- openvswitch.tools
- ovn
- ovn.dev
- ovn.lib
- ovn.man
- ovn.tools
- perl5Packages.SysVirt
- perl5Packages.SysVirt.devdoc
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- xen (python313Packages.xen)
- xen.boot (python313Packages.xen.boot)
- xen.dev (python313Packages.xen.dev)
- xen.doc (python313Packages.xen.doc)
- xen.man (python313Packages.xen.man)
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- python314Packages.xen
- python314Packages.xen.boot
- python314Packages.xen.dev
- python314Packages.xen.doc
- python314Packages.xen.man
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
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
- xen-guest-agent

  :white_check_mark: 5 packages built:

- compactor
- firehol
- nixpkgs-manual
- tcpdump
- tcpreplay

---

Error logs: `x86_64-linux`

openvswitch
<pre>ERROR: All 18 tests were run,
6 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [openvswitch 3.6.1] testsuite: 1114 1116 1137 1138 1139 2081 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:7047: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:5773: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:5775: check] Error 2</pre>

openvswitch-dpdk
<pre>ERROR: All 5 tests were run,
1 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [openvswitch 3.6.1] testsuite: 1138 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:7047: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:5773: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:5775: check] Error 2</pre>
