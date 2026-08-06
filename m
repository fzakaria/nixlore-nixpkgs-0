From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.84.0 -> 0.84.1
Date: Thu, 06 Aug 2026 08:55:13 +0000
Message-ID: <549673.c5202511917@nixpkgs.nixlore.dev>
In-Reply-To: <549673@nixpkgs.nixlore.dev>
References: <549673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549673#issuecomment-5202511917
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549673`
Commit: `3d89be5ec86e072fc4468cdbbb851e6c98e4521a`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- envision
- envision-unwrapped
- haskellPackages.manatee-all
- haskellPackages.manatee-terminal
- haskellPackages.termonad
- haskellPackages.vte
- haskellPackages.vtegtk3
- termonad

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 5 packages failed to build:

- cot (python314Packages.cot)
- kata-runtime
- python313Packages.cot
- qemu_full
- quickgui

  :white_check_mark: 85 packages built:

- OVMFFull
- alpaca
- appvm
- apx-gui
- blackbox-terminal
- cherrytree
- cinnamon-gsettings-overrides
- colima
- debos
- diffoscope
- distroshelf
- field-monitor
- gamt
- geany-with-vte
- germinal
- gnome-boxes
- gnome-builder
- gnome-console
- gnome-manuals
- gnome-terminal
- gnomeExtensions.ddterm
- goldboot
- gtkd
- gtkdialog
- gtkterm
- guake
- guestfs-tools
- haskellPackages.gi-vte
- ivyterm
- kermit-terminal
- libfoundry
- libguestfs (python314Packages.guestfs)
- libguestfs-with-appliance
- lima
- lima-full
- lxterminal
- mate-terminal
- mkosi-full
- mlterm
- mlterm-wayland
- nemiver
- nemu
- neovim-gtk
- newelle
- open-watcom-bin
- open-watcom-bin-unwrapped
- orbiton
- out-of-tree
- pantheon-tweaks
- pantheon.elementary-code
- pantheon.elementary-terminal
- pods
- ptyxis
- python313Packages.guestfs
- qemu
- qemu_kvm
- qtemu
- quickemu
- remmina
- roxterm
- sakura
- seabird
- stupidterm
- terminator
- themechanger
- tilda
- tilix
- timeshift
- timeshift-minimal
- timeshift-unwrapped
- tym
- vagrant
- vala-language-server
- virt-manager
- virt-v2v
- virt-viewer
- vmctl
- vscode-extensions.prince781.vala
- vte
- vte-gtk4
- waydroid-helper
- xemu
- xfce4-terminal
- youtrack
- zepp-simulator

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
============================== 48 errors in 3.60s ==============================</pre>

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
============================== 48 errors in 3.26s ==============================</pre>
