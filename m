From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/network-interfaces: remove network-setup
Date: Mon, 19 Jan 2026 00:03:03 +0000
Message-ID: <481473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481473
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #154737, #445496 and adds a way to reset the scripted network setup.

See the commit messages for details.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested via
  - [x] `nixosTests.networking.scripted`
  - [x] `nixosTests.networking.networkd`
  - [x] `nixosTests.networking.*.dynamicInterface` (new)
  - [x] `nixosTests.ipv6`
  - [x] `nixosTests.systemd-resolved`
  - [x] `nixosTests.containers-bridge`
  - [x] `nixosTests.containers-custom-pkgs`
  - [x] `nixosTests.containers-ephemeral`
  - [x] `nixosTests.containers-extra_veth`
  - [x] `nixosTests.containers-hosts`
  - [x] `nixosTests.containers-imperative`
  - [x] `nixosTests.containers-ip`
  - [x] `nixosTests.containers-macvlans`
  - [x] `nixosTests.containers-names`
  - [x] `nixosTests.containers-nested`
  - [x] `nixosTests.containers-physical_interfaces`
  - [x] `nixosTests.containers-portforward`
  - [x] `nixosTests.containers-reloadable`
  - [x] `nixosTests.containers-require-bind-mounts`
  - [x] `nixosTests.containers-restart_networking`
  - [x] `nixosTests.containers-tmpfs`
  - [x] `nixosTests.containers-unified-hierarchy`
  - [x] running this on my router

- [x] Built manual (`nix build -f nixos/release.nix manual.x86_64-linux`)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481473
base-commit: 45228c11f8e1d37e3f503a8cf72cb725c912d2b7
