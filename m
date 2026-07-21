From: "Tadomika-Ari" <Tadomika-Ari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux-wallpaperengine: 0-unstable-2026-05-12 -> 0-unstable-2026-06-09
Date: Tue, 21 Jul 2026 23:41:32 +0000
Message-ID: <544371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544371
X-GitHub-Login: Tadomika-Ari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update `linux-wallpaperengine` from `0-unstable-2026-05-12` to `0-unstable-2026-06-09`.

Upstream changelog highlights since the last packaged commit:
- Refactor: removed subprocess usage in favor of D-Bus, wired up to JavaScript (Almamu/linux-wallpaperengine#606)
- Various fixes and features (Wayland viewport handling, `--layer` CLI flag, TEXS0001 animated texture format support, media thumbnail fallback)

Full commit history: https://github.com/Almamu/linux-wallpaperengine/compare/a8ce9b6aa14cc10f0396bbb74a16ca12ed3990dc...b016d7d1fdcf4e5fd2f9c9fa420a8aaa07fee02d

**Breaking/notable change:** this update adds a new build dependency on `dbus`, required by the D-Bus refactor mentioned above (#606). Added `dbus` to `buildInputs`.

Also adding myself as maintainer since the package currently has none.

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
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/544371
base-commit: 9078ba19360a172dc694d73c1c5d21c3718890ed
