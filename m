From: "amaanq" <amaanq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: enable parallel building
Date: Wed, 19 Aug 2026 02:51:38 +0000
Message-ID: <554151.c5336916813@nixpkgs.nixlore.dev>
In-Reply-To: <554151@nixpkgs.nixlore.dev>
References: <554151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554151#issuecomment-5336916813
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554151`
Commit: `f2cf00ca59f4155069348c8a8a848cf9974007f7`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- cot (python314Packages.cot)
- magnumclient
- mistralclient
- neutronclient
- openstackclient-full
- python313Packages.aodhclient
- python313Packages.cot
- python313Packages.osprofiler
- python313Packages.otcextensions
- python313Packages.python-magnumclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-troveclient
- python313Packages.tempest
- troveclient

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 110 packages built:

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
- manilaclient
- mkosi-full
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- openstackclient
- out-of-tree
- prowler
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
- python313Packages.python-barbicanclient
- python313Packages.python-cinderclient
- python313Packages.python-designateclient
- python313Packages.python-glanceclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-keystoneclient
- python313Packages.python-manilaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-watcherclient
- python313Packages.python-zaqarclient
- python313Packages.python-zunclient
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
- python314Packages.tempest
- qemu
- qemu-user
- qemu-utils
- qemu_full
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
- vagrant
- virt-v2v
- vmctl
- watcherclient
- youtrack
- zpool-auto-expand-partitions
- zunclient

---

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
============================= 48 errors in 23.95s ==============================</pre>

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
============================= 48 errors in 26.53s ==============================</pre>
