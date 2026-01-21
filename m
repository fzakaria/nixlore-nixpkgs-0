From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bridge-utils: add man output
Date: Wed, 21 Jan 2026 19:45:48 +0000
Message-ID: <482333.c3780830296@nixpkgs.nixlore.dev>
In-Reply-To: <482333@nixpkgs.nixlore.dev>
References: <482333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482333#issuecomment-3780830296
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482333`
Commit: [`c532c5fc816f9a0ebe2cf478d7a8d8d44a88241b`](https://github.com/NixOS/nixpkgs/commit/c532c5fc816f9a0ebe2cf478d7a8d8d44a88241b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c532c5fc816f9a0ebe2cf478d7a8d8d44a88241b..pull/482333/head))
Merge: [`898e4bb03a4ec6e7298b7ba10e412e7690e556a0`](https://github.com/NixOS/nixpkgs/commit/898e4bb03a4ec6e7298b7ba10e412e7690e556a0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21220966685

---
### `x86_64-linux`

  :white_check_mark: 73 packages built:

- appvm
- bridge-utils
- bridge-utils.man
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm2
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- k3s (k3s_1_34)
- k3s_1_32
- k3s_1_33
- k3s_1_35
- kraft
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
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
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
- rke2 (rke2_1_34, rke2_stable)
- rke2_1_32
- rke2_1_33
- rke2_1_35 (rke2_latest)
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

- docker-machine-kvm2

  :white_check_mark: 49 packages built:

- appvm
- bridge-utils
- bridge-utils.man
- collectd
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
- k3s (k3s_1_34)
- k3s_1_32
- k3s_1_33
- k3s_1_35
- libguestfs (python313Packages.guestfs)
- libguestfs.guestfsd (python313Packages.guestfs.guestfsd)
- librenms
- libvirt
- libvirt-dbus
- libvirt-dbus.man
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt
- ocamlPackages_latest.ocaml_libvirt
- perlPackages.SysVirt (perl5Packages.SysVirt)
- perlPackages.SysVirt.devdoc (perl5Packages.SysVirt.devdoc)
- pipework
- podman-bootc
- prometheus-libvirt-exporter
- python313Packages.libvirt
- python313Packages.libvirt.dist
- python314Packages.guestfs
- python314Packages.guestfs.guestfsd
- python314Packages.libvirt
- python314Packages.libvirt.dist
- rke2 (rke2_1_34, rke2_stable)
- rke2_1_32
- rke2_1_33
- rke2_1_35 (rke2_latest)
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- virtnbdbackup.dist

---

Error logs: `aarch64-linux`

docker-machine-kvm2
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/vn5sj0kxsyzbg8ma5vz8aq38hw3kzwq0-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
skipping kvm2-arm64 till https://github.com/kubernetes/minikube/issues/19959 is fixed
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;out/docker-machine-driver-kvm2&#x27;: No such file or directory</pre>
