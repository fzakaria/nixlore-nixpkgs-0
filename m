From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcpdump: 4.99.6 -> 4.99.7
Date: Fri, 25 Sep 2026 21:54:12 +0000
Message-ID: <566965.c5840193829@nixpkgs.nixlore.dev>
In-Reply-To: <566965@nixpkgs.nixlore.dev>
References: <566965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566965#issuecomment-5840193829
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566965`
Commit: `cdc46a7e067839aa6c6a4d50745bbd26cb28f523`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- htcondor
- haskellPackages.libvirt-hs
- haskellPackages.batchd-libvirt

  ❌ 41 packages failed to build:

- kraft
- libvirt
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- libvmi
- minikube
- openvswitch
- openvswitch-dpdk
- libvirt-glib
- mgmt
- appvm
- libvirt-dbus
- perlPackages.SysVirt (perl5Packages.SysVirt)
- prometheus-libvirt-exporter
- gnome-boxes
- podman-bootc
- libguestfs (python314Packages.guestfs)
- xen (python314Packages.xen)
- field-monitor
- qemu_xen
- collectd
- libguestfs-with-appliance
- python314Packages.libvirt-python
- rubyPackages_3_3.ruby-libvirt
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- guestfs-tools
- virt-viewer
- rubyPackages_4_0.ruby-libvirt
- xen-guest-agent
- virtnbdbackup
- virt-top
- virt-manager
- python313Packages.xen
- ovn
- pipework
- virt-v2v
- python313Packages.libvirt-python
- python313Packages.guestfs
- librenms
- ocamlPackages.oxenstored (ocamlPackages_latest.oxenstored)
- vagrant
- diffoscope

  ✅ 4 packages built:

- firehol
- compactor
- tcpdump
- tcpreplay

---

openvswitch
<pre>ERROR: All 7 tests were run,
2 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [openvswitch 4.0.0] testsuite: 1163 1164 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:6559: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:5349: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:5351: check] Error 2</pre>

openvswitch-dpdk
<pre>ERROR: All 7 tests were run,
3 failed unexpectedly.
## -------------------------- ##
## testsuite.log was created. ##
## -------------------------- ##

Please send &#x27;tests/testsuite.log&#x27; and all information you think might help:

   To: &lt;bugs@openvswitch.org&gt;
   Subject: [openvswitch 4.0.0] testsuite: 1163 1164 1165 failed

You may investigate any problem if you feel able to do so, in which
case the test suite provides a good starting point.  Its output may
be found below &#x27;tests/testsuite.dir&#x27;.

make[2]: *** [Makefile:6559: check-local] Error 1
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:5349: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:5351: check] Error 2</pre>
