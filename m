From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 11.7.0 -> 12.0.0
Date: Sun, 04 Jan 2026 10:44:40 +0000
Message-ID: <454185.c3707963117@nixpkgs.nixlore.dev>
In-Reply-To: <454185@nixpkgs.nixlore.dev>
References: <454185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454185#issuecomment-3707963117
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454185`
Commit: `47f455c55ee7ab65fdcba17d41631072e8517273`

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- perl538Packages.SysVirt
- perl540Packages.SysVirt
- rubyPackages_3_5.ruby-libvirt

  :x: 1 package failed to build:

- docker-machine-kvm2

  :white_check_mark: 36 packages built:

- appvm
- collectd
- fdroidserver
- fdroidserver.dist
- field-monitor
- gnome-boxes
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
- perlPackages.SysVirt
- perlPackages.SysVirt.devdoc
- podman-bootc
- prometheus-libvirt-exporter
- python312Packages.guestfs
- python312Packages.guestfs.guestfsd
- python312Packages.libvirt
- python312Packages.libvirt.dist
- python313Packages.libvirt
- python313Packages.libvirt.dist
- rubyPackages.ruby-libvirt (rubyPackages_3_3.ruby-libvirt)
- rubyPackages_3_4.ruby-libvirt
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
