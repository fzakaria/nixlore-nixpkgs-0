From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] gnome: 50.2 -> 50.3
Date: Sat, 18 Jul 2026 22:12:59 +0000
Message-ID: <543345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543345
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Announcement: https://discourse.gnome.org/t/gnome-50-3-is-released/36690
- Changelog: https://download.gnome.org/sources/gnome-build-meta/50/gnome-build-meta-50.3.news

Some of the necessary updates are already on `staging` and/or `master`.

Package updates that are handled separately as they need to go through staging:

- https://github.com/NixOS/nixpkgs/pull/543053 + https://github.com/NixOS/nixpkgs/pull/549705
  - Also included in https://github.com/NixOS/nixpkgs/pull/541158
- https://github.com/NixOS/nixpkgs/pull/543060
- https://github.com/NixOS/nixpkgs/pull/543309
- https://github.com/NixOS/nixpkgs/pull/543299

Closes https://github.com/NixOS/nixpkgs/issues/547791

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. — `nixosTests.gnome{,-extensions}`
  - [x] [Package tests] at `passthru.tests`. — For `glycin-loaders`, `glycin-thumbnailer`, `libglycin`, `mutter`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Verified basic functionality of GNOME in a VM.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/543345
base-commit: 4261666ac3a43b88bbf86a13776818dc9577d26a
