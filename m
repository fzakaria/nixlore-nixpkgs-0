From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: drop unused libgcrypt dependency
Date: Wed, 16 Sep 2026 12:01:52 +0000
Message-ID: <563853.c5697085491@nixpkgs.nixlore.dev>
In-Reply-To: <563853@nixpkgs.nixlore.dev>
References: <563853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563853#issuecomment-5697085491
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 563853`
Commit: [`10318b90a623c0a123de431908fec2aa8fb7a3c1`](https://github.com/NixOS/nixpkgs/commit/10318b90a623c0a123de431908fec2aa8fb7a3c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/10318b90a623c0a123de431908fec2aa8fb7a3c1..pull/563853/head))
Merge: [`1511479743375ecdcf4c062b877825de6c4586c7`](https://github.com/NixOS/nixpkgs/commit/1511479743375ecdcf4c062b877825de6c4586c7)

Triggered by @ShadowRZ (23130178)
Logs: https://github.com/ShadowRZ/nixpkgs-review-gha/actions/runs/35090207249/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- field-monitor
:white_check_mark: 28 packages built:

- collectd
- appvm
- gnome-boxes
- librenms
- libvirt
- libvirt-dbus
- libvirt-glib
- libguestfs (python314Packages.guestfs)
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- libvmi
- python313Packages.libvirt-python
- python313Packages.guestfs
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- python314Packages.libvirt-python
- virt-manager
- virt-top
- vagrant
- virt-viewer
- virtnbdbackup
- virt-v2v
- diffoscope

---
### `aarch64-linux`
:x: 1 package failed to build:

- field-monitor
:white_check_mark: 26 packages built:

- appvm
- collectd
- gnome-boxes
- libguestfs (python314Packages.guestfs)
- libvirt
- libvirt-dbus
- libvirt-glib
- mgmt
- minikube
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- librenms
- python313Packages.libvirt-python
- python313Packages.guestfs
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- python314Packages.libvirt-python
- virt-manager
- virt-top
- virt-viewer
- virtnbdbackup
- vagrant
- diffoscope

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- python313Packages.libvirt-python
- python314Packages.libvirt-python
- virt-manager
:white_check_mark: 11 packages built:

- appvm
- libvirt
- libvirt-glib
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- virt-viewer
