From: "lbeierlieb" <lbeierlieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] usbvfiod: fix links for homepage and changelog
Date: Wed, 22 Apr 2026 12:26:26 +0000
Message-ID: <512367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512367
X-GitHub-Login: lbeierlieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#509586 introduced usbvfiod to nixpkgs last week. @snue realized on [NixOS Search](https://search.nixos.org/packages?channel=unstable&include_modular_service_options=1&include_nixos_options=1&query=usbvfiod) that the homepage attribute still points to the github page of cloud-hypervisor (whose derivation I used as the template for usbvfiod's derivation).

This PR fixes the homepage and changelog attributes (there was also a typo in the changelog URL), and it adds @snue as a package maintainer ([his maintainer entry for reference](https://github.com/NixOS/nixpkgs/blob/ae3803233d8c8dcc524862ab39ac41723c3dd21b/maintainers/maintainer-list.nix#L25598)).

These changes do not affect the binary, only the meta field.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512367
base-commit: ae3803233d8c8dcc524862ab39ac41723c3dd21b
