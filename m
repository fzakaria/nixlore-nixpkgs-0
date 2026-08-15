From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freshrss-extensions: fix various versions
Date: Sat, 15 Aug 2026 22:33:22 +0000
Message-ID: <553140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553140
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ~~(#553133)~~ #541820

# demo
- [pinned commit](https://github.com/FreshRSS/xExtension-Demo/commit/8d60f71a2f0411f5fbbb1f88a57791cee0848f35)
- [version](https://github.com/FreshRSS/xExtension-Demo/blob/8d60f71a2f0411f5fbbb1f88a57791cee0848f35/metadata.json#L5)

# title-wrap
- [pinned commit](https://github.com/FreshRSS/Extensions/commit/42c32bfd9af2d816933cf310e24d25888a8e167d)
- [version](https://github.com/FreshRSS/Extensions/blob/42c32bfd9af2d816933cf310e24d25888a8e167d/extensions.json#L536)

# unsafe-auto-login
- [pinned commit](https://github.com/FreshRSS/Extensions/commit/42c32bfd9af2d816933cf310e24d25888a8e167d)
- [version](https://github.com/FreshRSS/Extensions/blob/42c32bfd9af2d816933cf310e24d25888a8e167d/extensions.json#L580)

# youtube
- [pinned commit](https://github.com/FreshRSS/Extensions/commit/42c32bfd9af2d816933cf310e24d25888a8e167d)
- [version](https://github.com/FreshRSS/Extensions/blob/42c32bfd9af2d816933cf310e24d25888a8e167d/extensions.json#L624)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553140
base-commit: 3fdcaa7dff60f20e96c2f01ddfc14ac9c129540d
