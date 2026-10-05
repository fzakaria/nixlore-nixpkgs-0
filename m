From: "1Git2Clone" <1Git2Clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caelestia-firefox-theme: init at 0-unstable-2026-10-07
Date: Mon, 05 Oct 2026 21:30:19 +0000
Message-ID: <570636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570636
X-GitHub-Login: 1Git2Clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

I was ricing my NixOS setup on Caelestia and needed [this extension] as part of
the setup. Currently it's in [caelestia-dots/caelestia] (not
[caelestia-dots/shell]) and to set it up in Nix you need to make a package like
[this](https://github.com/1Git2Clone/nixos-dotfiles/blob/6b551d0b896d99794954644de4118d0d4834c37c/pkgs/caelestiafox.nix)
for it.

Caelestia already exists as a part of nixpkgs and one of the main features it
gives is its colorschemes.

With this package having your firefox's colorscheme the same as your desktop is
as easy as adding `pkgs.caelestia-firefox-theme` (through
`nativeMessagingHosts`) in your nix files and installing one extension (either
manually or setting that up with nix files too).

Without this package you'd have to hand-write all of those... 50-70 lines of
nix. :wilted_flower:

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
      other READMEs.
- [x] Follows the [automation/AI policy].

[this extension]: https://addons.mozilla.org/en-US/firefox/addon/caelestiafox/
[caelestia-dots/caelestia]: https://github.com/caelestia-dots/caelestia/tree/main/packages/caelestia-firefox-theme
[caelestia-dots/shell]: https://github.com/caelestia-dots/shell
[upstream repo]: https://github.com/caelestia-dots/caelestia
[`PKGBUILD` file]: https://github.com/caelestia-dots/caelestia/blob/d459e9182ae55ba7eb29fa90781297224911d6bd/packages/caelestia-firefox-theme/PKGBUILD

[Theme API]: https://developer.mozilla.org/en-US/docs/Mozilla/Add-ons/WebExtensions/manifest.json/theme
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570636
base-commit: 3ad233133279db5dc97c4a559591ffd7956be62a
