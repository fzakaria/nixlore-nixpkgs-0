From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 11.1.0 -> 11.1.1
Date: Sat, 12 Sep 2026 09:59:07 +0000
Message-ID: <557176.r5186088634@nixpkgs.nixlore.dev>
In-Reply-To: <557176@nixpkgs.nixlore.dev>
References: <557176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557176#pullrequestreview-5186088634
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/557176/commits/891ef8fe57ab4ce0c6997428b667fffe6abf1c4f) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE  (*too many*)
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [x] all depending packages build  (*see below*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More:

- [ ] license matches upstream  (*see below*)
- [x] `pkgs.qemu.tests` build/pass
- [x] `nixosTests.qemu-{firmware,vm-{external-disk-image,restrictnetwork,store,volatile-root}}` build/pass

##### Possible improvements

Following https://wiki.qemu.org/License, the license should be `gpl2Only`.

##### Comments

[`qemu_full` also fails on Hydra](https://hydra.nixos.org/build/344998527)

#### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `891ef8fe57ab4ce0c6997428b667fffe6abf1c4f`

---
##### `x86_64-linux`

  :x: 1 package failed to build:

- qemu_full

  :white_check_mark: 132 packages built:

- OVMFFull
- alpine-make-vm-image
- barbicanclient
- cloud-init
- cloud-utils
- colima
- cot
- debos
- diffoscope
- glanceclient
- gnome-boxes
- goldboot
- guestfs-tools
- heatclient
- ironicclient
- kata-runtime
- libguestfs (python314Packages.guestfs)
- libguestfs-with-appliance
- lima
- lima-full
- magnumclient
- manilaclient
- mistralclient
- mkosi-full
- nemu
- neutronclient
- ocamlPackages.ocaml-solo5
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient
- openstackclient-full
- out-of-tree
- prowler
- python313Packages.aodhclient
- python313Packages.cot
- python313Packages.guestfs
- python313Packages.keystoneauth1
- python313Packages.openstacksdk
- python313Packages.os-client-config
- python313Packages.osc-lib
- python313Packages.osc-placement
- python313Packages.oslo-concurrency
- python313Packages.oslo-db
- python313Packages.oslo-log
- python313Packages.oslo-metrics
- python313Packages.oslo-serialization
- python313Packages.oslo-utils
- python313Packages.osprofiler
- python313Packages.otcextensions
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-magnumclient
- python313Packages.python-manilaclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
- python313Packages.qemu
- python313Packages.tempest
- python314Packages.aodhclient
- python314Packages.cot
- python314Packages.keystoneauth1
- python314Packages.openstacksdk
- python314Packages.os-client-config
- python314Packages.osc-lib
- python314Packages.osc-placement
- python314Packages.oslo-concurrency
- python314Packages.oslo-db
- python314Packages.oslo-log
- python314Packages.oslo-metrics
- python314Packages.oslo-serialization
- python314Packages.oslo-utils
- python314Packages.osprofiler
- python314Packages.otcextensions
- python314Packages.python-barbicanclient
- python314Packages.python-cinderclient
- python314Packages.python-designateclient
- python314Packages.python-glanceclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-keystoneclient
- python314Packages.python-magnumclient
- python314Packages.python-manilaclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.python-zaqarclient
- python314Packages.python-zunclient
- python314Packages.qemu
- python314Packages.tempest
- qemu
- qemu-python-utils
- qemu-user
- qemu-utils
- qemu_kvm
- qemu_test
- qemu_xen
- qtemu
- quickemu
- quickgui
- seconlay
- solo5
- swiftclient
- tests.cross.mbuffer
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- troveclient
- vagrant
- virt-v2v
- vmctl
- watcherclient
- youtrack
- zpool-auto-expand-partitions
- zunclient

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
