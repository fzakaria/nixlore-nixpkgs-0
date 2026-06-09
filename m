From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Tue, 09 Jun 2026 18:00:42 +0000
Message-ID: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:

- https://github.com/netbox-community/netbox/releases/tag/v4.6.0
- https://github.com/netbox-community/netbox/releases/tag/v4.6.1
- https://github.com/netbox-community/netbox/releases/tag/v4.6.2
- https://github.com/netbox-community/netbox/releases/tag/v4.6.3
- https://github.com/netbox-community/netbox/releases/tag/v4.6.4
- https://github.com/netbox-community/netbox/releases/tag/v4.6.5
- https://github.com/netbox-community/netbox/releases/tag/v4.6.6
- https://github.com/netbox-community/netbox/releases/tag/v4.6.7
- https://github.com/netbox-community/netbox/releases/tag/v4.6.8

Full changelog: https://github.com/netbox-community/netbox/compare/v4.5.9...v4.6.8

Also updates the following plugins from netbox_4_5:

netbox-attachments: 11.2.1 -> 11.2.3
netbox-bgp: 0.18.1 -> 0.19.0
netbox-contract: 2.4.5 -> 2.4.6
netbox-custom-objects: 0.5.1 -> 0.5.2
netbox-dns: 1.5.9 -> 1.5.10
netbox-data-flows: 1.5.2 -> 1.5.3
netbox-floorplan-plugin: 0.9.1 -> 0.9.2
netbox-inventory: 2.5.1 -> 2.6.0
netbox-qrcode: 0.0.20 -> 0.0.21
netbox-secrets: 3.0.2 -> 3.1.0
netbox-security: 1.4.5 -> 1.5.9

Replaces #518557

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530025
base-commit: 6007f0982a3baedf6a731d0d9940421d24ca21bc
