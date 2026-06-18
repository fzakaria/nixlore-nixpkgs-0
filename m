From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update powerpc64le-unknown-linux-gnu bootstrap-files
Date: Thu, 18 Jun 2026 19:01:25 +0000
Message-ID: <502868.c4745227474@nixpkgs.nixlore.dev>
In-Reply-To: <502868@nixpkgs.nixlore.dev>
References: <502868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502868#issuecomment-4745227474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store --realize /nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu
this path will be fetched (57.53 MiB download, 184.55 MiB unpacked):
  /nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu
copying path '/nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu' from 'https://cache.nixos.org'...
$ aws s3 cp --recursive --acl public-read /nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/ s3://nixpkgs-tarballs/stdenv/powerpc64le-unknown-linux-gnu/4def26f6e59f6059e1ff4367f743f530739046bf
upload: ../../../../../../nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/busybox to s3://nixpkgs-tarballs/stdenv/powerpc64le-unknown-linux-gnu/4def26f6e59f6059e1ff4367f743f530739046bf/busybox
upload: ../../../../../../nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz to s3://nixpkgs-tarballs/stdenv/powerpc64le-unknown-linux-gnu/4def26f6e59f6059e1ff4367f743f530739046bf/bootstrap-tools.tar.xz
$ sha256sum bootstrap-tools.tar.xz busybox
ecc0894582cf85c4199fa4116a832fb6e80296ac5b9725b8fff6496f7f5f97b7  bootstrap-tools.tar.xz
e7516649dbe702e88c143b1f0ce0b9cb9910ef15a8ed3ae0c3cbc4f57ec36650  busybox
$ sha256sum /nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/*
ecc0894582cf85c4199fa4116a832fb6e80296ac5b9725b8fff6496f7f5f97b7  /nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz
e7516649dbe702e88c143b1f0ce0b9cb9910ef15a8ed3ae0c3cbc4f57ec36650  /nix/store/likmilsb0w9mrjd73x62vz88sahx2gbc-stdenv-bootstrap-tools-powerpc64le-unknown-linux-gnu/on-server/busybox
```
