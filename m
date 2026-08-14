From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: 11.0.3 -> 11.1.0
Date: Fri, 14 Aug 2026 04:41:03 +0000
Message-ID: <551496.c5289560957@nixpkgs.nixlore.dev>
In-Reply-To: <551496@nixpkgs.nixlore.dev>
References: <551496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551496#issuecomment-5289560957
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551496 --additional-package qemu.passthru.tests`
Commit: `e76f373ea39f8687d28be327ffc8139a8423745f`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cot (python314Packages.cot)
- python313Packages.cot
- qemu_full

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 127 packages built:

- OVMFFull
- alpine-make-vm-image
- barbicanclient
- cloud-init
- cloud-utils
- colima
- debos
- diffoscope
- glanceclient
- gnome-boxes
- goldboot
- heatclient
- ironicclient
- kata-runtime
- libguestfs (python314Packages.guestfs)
- lima
- lima-full
- magnumclient
- manilaclient
- mistralclient
- mkosi-full
- nemu
- neutronclient
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient
- openstackclient-full
- out-of-tree
- prowler
- python313Packages.aodhclient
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
- qemu-utils (qemu.passthru.tests.qemu-utils-builds)
- qemu.passthru.tests.qemu-tests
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

---

Error logs: `x86_64-linux`

cot
<pre>ERROR COT/platforms/tests/test_cisco_iosxrv.py
ERROR COT/platforms/tests/test_cisco_iosxrv_9000.py
ERROR COT/platforms/tests/test_cisco_nexus_9000v.py
ERROR COT/platforms/tests/test_cisco_nxosv.py
ERROR COT/platforms/tests/test_platform.py
ERROR COT/tests/test_data_validation.py
ERROR COT/tests/test_doctests.py
ERROR COT/tests/test_file_reference.py
ERROR COT/tests/test_utilities.py
ERROR COT/tests/test_xml_file.py
ERROR COT/ui/tests/test_cli.py
ERROR COT/ui/tests/test_doctests.py
ERROR COT/ui/tests/test_ui.py
ERROR COT/vm_description/ovf/tests/test_hardware.py
ERROR COT/vm_description/ovf/tests/test_item.py
ERROR COT/vm_description/ovf/tests/test_ovf.py
ERROR COT/vm_description/ovf/tests/test_utilities.py
ERROR COT/vm_description/tests/test_vm_description.py
!!!!!!!!!!!!!!!!!!! Interrupted: 48 errors during collection !!!!!!!!!!!!!!!!!!!
============================= 48 errors in 20.69s ==============================</pre>

python313Packages.cot
<pre>ERROR COT/platforms/tests/test_cisco_iosxrv.py
ERROR COT/platforms/tests/test_cisco_iosxrv_9000.py
ERROR COT/platforms/tests/test_cisco_nexus_9000v.py
ERROR COT/platforms/tests/test_cisco_nxosv.py
ERROR COT/platforms/tests/test_platform.py
ERROR COT/tests/test_data_validation.py
ERROR COT/tests/test_doctests.py
ERROR COT/tests/test_file_reference.py
ERROR COT/tests/test_utilities.py
ERROR COT/tests/test_xml_file.py
ERROR COT/ui/tests/test_cli.py
ERROR COT/ui/tests/test_doctests.py
ERROR COT/ui/tests/test_ui.py
ERROR COT/vm_description/ovf/tests/test_hardware.py
ERROR COT/vm_description/ovf/tests/test_item.py
ERROR COT/vm_description/ovf/tests/test_ovf.py
ERROR COT/vm_description/ovf/tests/test_utilities.py
ERROR COT/vm_description/tests/test_vm_description.py
!!!!!!!!!!!!!!!!!!! Interrupted: 48 errors during collection !!!!!!!!!!!!!!!!!!!
============================= 48 errors in 11.59s ==============================</pre>

qemu_full
<pre>./target/hexagon/gen_trans_funcs.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3&quot;
./target/hexagon/gen_op_attribs.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3&quot;
./target/hexagon/gen_analyze_funcs.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3&quot;
./target/hexagon/gen_tcg_funcs.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3&quot;
./target/hexagon/gen_printinsn.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3&quot;
./subprojects/keycodemapdb/tools/keymap-gen: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3&quot;
./subprojects/keycodemapdb/tests/python3: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh&quot;
./subprojects/keycodemapdb/tests/python2: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh&quot;
./subprojects/keycodemapdb/tests/rust: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh&quot;
./subprojects/libvfio-user/test/test-client-server.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash&quot;
./subprojects/libvfio-user/test/test-lspci.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash&quot;
./subprojects/libvfio-user/test/test-linkage.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash&quot;
./subprojects/libvfio-user/scripts/coverity.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh&quot;
./subprojects/libvfio-user/scripts/pre-push.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/sh&quot;
./subprojects/libvfio-user/scripts/scan-build.sh: interpreter directive changed from &quot;#!/bin/bash&quot; to &quot;/nix/store/byi2zpy2bgcf3dr6y0l8m50rmjj8z7q1-bash-5.3p15/bin/bash&quot;
patching script interpreter paths in ./configure
configure flags: --disable-dependency-tracking --prefix=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0 --bindir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/bin --sbindir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/sbin --includedir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/include --mandir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/share/man --infodir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/share/info --docdir=/nix/store/mh0na3win9zz2rziqyk2xfldyg6ic5cc-qemu-11.1.0-doc/share/doc/qemu --libdir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/lib --libexecdir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/libexec --localedir=/nix/store/v13sdrsgvyyb5ar4ab9r73y70mw9gzxs-qemu-11.1.0/share/locale --disable-strip --enable-gnutls --enable-docs --enable-tools --localstatedir=/var --sysconfdir=/etc --cross-prefix= --enable-guest-agent --enable-numa --enable-seccomp --enable-smartcard --enable-spice --enable-usb-redir --enable-linux-aio --enable-gtk --enable-rbd --enable-glusterfs --enable-opengl --enable-virglrenderer --enable-tpm --enable-libiscsi --smbd=/nix/store/dr3d5ahyhrf2kc7lb4y1iyk2w1ymd0f0-samba-4.23.10/bin/smbd --enable-linux-io-uring --enable-fuse --enable-capstone --enable-brlapi
Using &#x27;./build&#x27; as the directory for build output
ERROR: unknown option --enable-glusterfs
Try &#x27;/build/qemu-11.1.0/configure --help&#x27; for more information</pre>
