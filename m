From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] gnome: 50.3 -> 50.4
Date: Sat, 08 Aug 2026 19:06:17 +0000
Message-ID: <550562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550562
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Announcement: https://discourse.gnome.org/t/gnome-50-4-is-released/37469
- Changelog: https://download.gnome.org/sources/gnome-build-meta/50/gnome-build-meta-50.4.news

Some of the necessary updates are already on `staging` and/or `master`.

Package updates that are handled separately as they need to go through staging:

- at-spi2-core: https://github.com/NixOS/nixpkgs/pull/549705
- glib: https://github.com/NixOS/nixpkgs/pull/543299
- libadwaita: https://github.com/NixOS/nixpkgs/pull/548959
- vte: https://github.com/NixOS/nixpkgs/pull/549673

Previous GNOME update:

- https://github.com/NixOS/nixpkgs/pull/543345
- https://github.com/NixOS/nixpkgs/pull/550560

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. — `nixosTests.gnome{,-extensions}`
  - [x] [Package tests] at `passthru.tests`. — For `gdm`, `mutter`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Tested basic functionality of GNOME in a VM. Also tested auto-login.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550562
base-commit: 8dc4b31ed9bde26f81b732101f42744c6f29c2f2
