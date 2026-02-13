From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raffi: 0.12.0 -> 0.20.0
Date: Fri, 13 Feb 2026 15:16:44 +0000
Message-ID: <490134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490134
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update raffi from 0.12.0 to 0.20.0.

### Changes since 0.12.0

- [v0.13.0](https://github.com/chmouel/raffi/releases/tag/v0.13.0)
- [v0.14.0](https://github.com/chmouel/raffi/releases/tag/v0.14.0)
- [v0.15.0](https://github.com/chmouel/raffi/releases/tag/v0.15.0)
- [v0.16.0](https://github.com/chmouel/raffi/releases/tag/v0.16.0)
- [v0.17.0](https://github.com/chmouel/raffi/releases/tag/v0.17.0)
- [v0.18.1](https://github.com/chmouel/raffi/releases/tag/v0.18.1)
- [v0.19.0](https://github.com/chmouel/raffi/releases/tag/v0.19.0) — Emoji & Nerd Fonts picker addon
- [v0.20.0](https://github.com/chmouel/raffi/releases/tag/v0.20.0) — New config format v1 with auto-migration, JSON Schema generation

A fake `firefox` binary stub is created in `preCheck` so tests that parse config fixtures with firefox entries can validate binary-exists checks in the sandbox.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/490134
base-commit: 6201e203d09599479a3b3450ed24fa81537ebc4e
