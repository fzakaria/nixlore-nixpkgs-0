From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202605 -> 202608
Date: Fri, 21 Aug 2026 17:44:21 +0000
Message-ID: <555110.c5373286113@nixpkgs.nixlore.dev>
In-Reply-To: <555110@nixpkgs.nixlore.dev>
References: <555110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555110#issuecomment-5373286113
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555110 --additional-package edk2.tests`
Commit: `11cd2badf94fca0f2299741c4d7b7fb94fa02a78`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ocamlPackages_latest.oxenstored

  :white_check_mark: 49 packages built:

- OVMF
- OVMF-amdsev
- OVMF-cloud-hypervisor
- OVMF-inteltdx
- OVMF-xen
- OVMFFull
- appvm
- collectd
- diffoscope
- edk2
- edk2-uefi-shell
- edk2.tests.systemdBootExtraEntries
- edk2.tests.uefiUsb
- field-monitor
- gnome-boxes
- goldboot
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
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.guestfs
- python313Packages.libvirt-python
- python313Packages.xen
- python314Packages.libvirt-python
- xen (python314Packages.xen)
- qemu_xen
- quickemu
- quickgui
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

  :white_check_mark: 8 packages built:

- OVMF
- OVMF-cloud-hypervisor
- OVMFFull
- edk2
- edk2-uefi-shell
- edk2.tests.uefiUsb
- edk2.tests.systemdBootExtraEntries
- goldboot
- quickemu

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
