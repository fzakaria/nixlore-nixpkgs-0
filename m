From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: remove dns hack
Date: Wed, 20 Aug 2025 02:01:07 +0000
Message-ID: <434893.c3203888431@nixpkgs.nixlore.dev>
In-Reply-To: <434893@nixpkgs.nixlore.dev>
References: <434893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434893#issuecomment-3203888431
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434893`
Commit: `6c730b8ecfea725dfd0d62451071668bf52170d6`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 4 packages failed to build:

- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga

  :white_check_mark: 90 packages built:

- OVMFFull
- OVMFFull.fd
- _86Box
- _86Box-with-roms
- airlift
- airlift.dist
- buildah
- buildah.man
- charliecloud
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- devcontainer
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker (docker_28)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- fn-cli
- goldboot
- guix
- kata-runtime
- krunvm
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libslirp
- libslirp.debug
- lima
- lxd-lts
- melonDS
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- multipass
- nemu
- open-watcom-bin
- open-watcom-bin-unwrapped
- out-of-tree
- pipework
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- qemu
- qemu.debug
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.debug
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.debug
- qemu_test.doc
- qemu_test.ga
- qemu_xen
- qemu_xen.debug
- qemu_xen.doc
- qemu_xen.ga
- qtemu
- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- slirp4netns
- solo5
- solo5.debug
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vagrant
- virt-v2v
- vmctl
- wrkflw
- xemu
- xemu.debug

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- qemu_full
- qemu_full.doc
- qemu_full.ga

  :white_check_mark: 71 packages built:

- OVMFFull
- OVMFFull.fd
- _86Box
- airlift
- airlift.dist
- buildah
- buildah.man
- charliecloud
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- debos
- devcontainer
- docker (docker_28)
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- fn-cli
- goldboot
- guix
- kata-runtime
- krunvm
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- libslirp
- libslirp.debug
- lima
- lxd-lts
- melonDS
- mkosi-full
- mkosi-full.dist
- mkosi-full.man
- nemu
- out-of-tree
- pipework
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.jupyter-repo2docker
- python312Packages.jupyter-repo2docker.dist
- python313Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker.dist
- qemu
- qemu.doc
- qemu.ga
- qemu_kvm
- qemu_kvm.doc
- qemu_kvm.ga
- qemu_test
- qemu_test.doc
- qemu_test.ga
- qtemu
- quickemu
- rkboot
- slirp4netns
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vagrant
- vmctl
- wrkflw
- xemu
- xemu.debug

---
### `x86_64-darwin`

  :white_check_mark: 53 packages built:

- OVMFFull
- OVMFFull.fd
- _86Box
- _86Box-with-roms
- appvm
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- darwin.linux-builder (darwin.linux-builder-x86_64)
- diffoscope
- diffoscope.dist
- diffoscope.man
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- fdroidserver
- fdroidserver.dist
- goldboot
- libslirp
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- melonDS
- mgmt
- out-of-tree
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perlPackages.SysVirt (perl540Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl540Packages.SysVirt.devdoc)
- prometheus-libvirt-exporter
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- quickemu
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- virt-manager
- virt-viewer

---
### `aarch64-darwin`

  :white_check_mark: 51 packages built:

- _86Box
- _86Box-with-roms
- appvm
- colima
- cot (python313Packages.cot)
- cot.dist (python313Packages.cot.dist)
- darwin.linux-builder
- darwin.linux-builder-x86_64
- diffoscope
- diffoscope.dist
- diffoscope.man
- dosbox-staging
- dosbox-staging.man
- dosbox-x
- fdroidserver
- fdroidserver.dist
- libslirp
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- melonDS
- mgmt
- out-of-tree
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- perlPackages.SysVirt (perl540Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl540Packages.SysVirt.devdoc)
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.cot
- python312Packages.cot.dist
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- qemu
- qemu.doc
- qemu_full
- qemu_full.doc
- qemu_kvm
- qemu_kvm.doc
- qemu_test
- qemu_test.doc
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_1.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_4.ruby-libvirt
- virt-manager
- virt-viewer
