From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: 3.7.1 -> 4.0.0
Date: Wed, 02 Sep 2026 04:34:13 +0000
Message-ID: <558973.c5504423295@nixpkgs.nixlore.dev>
In-Reply-To: <558973@nixpkgs.nixlore.dev>
References: <558973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558973#issuecomment-5504423295
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558973 --tests`
Commit: `3234e13977e514efadb9a10e12caaa7abc968db5`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests

  :fast_forward: 3 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- ocamlPackages_latest.oxenstored

  :white_check_mark: 10 tests built:

- collectd.tests.collectd
- librenms.tests.librenms
- libvirt.tests.libvirtd (libvirt-dbus.tests.libvirtd)
- openvswitch.tests.default (openvswitch-dpdk.tests.default)
- openvswitch.tests.incus (openvswitch-dpdk.tests.incus)
- python313Packages.xen.tests.pkg-config
- xen.tests.pkg-config (python314Packages.xen.tests.pkg-config)
- qemu_xen.tests.qemu-tests
- qemu_xen.tests.qemu-utils-builds
- virt-v2v.tests.version

  :white_check_mark: 40 packages built:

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
- ocamlPackages.ocaml_libvirt
- ocamlPackages.oxenstored
- ocamlPackages_latest.ocaml_libvirt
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

ocamlPackages_latest.oxenstored
<pre>Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Warning: Cache directories could not be created: Permission denied; disabling
cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
File &quot;oxenstored/dune&quot;, line 7, characters 34-42:
7 |             xengnt xenmmap syslog xsd_glue systemd testing_status
                                      ^^^^^^^^
Error: Library &quot;xsd_glue&quot; not found.
-&gt; required by _build/default/oxenstored/xenstored_main.exe
-&gt; required by _build/install/default/sbin/oxenstored
-&gt; required by _build/default/oxenstored.install
-&gt; required by alias install
(cd _build/default/oxenstored &amp;&amp; ./configure) &gt; _build/default/oxenstored/paths.ml
Warning: Cache directories could not be created: Permission denied; disabling
cache
Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
</pre>
