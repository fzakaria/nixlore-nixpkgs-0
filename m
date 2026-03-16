From: "donnismoore" <donnismoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fantasque-sans-mono: use installFonts hook
Date: Mon, 16 Mar 2026 23:40:01 +0000
Message-ID: <500553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500553
X-GitHub-Login: donnismoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per Issue [#495640](https://github.com/NixOS/nixpkgs/issues/495640), updated fantasque-sans-mono to use the new installFonts hook. Pleasant side effect of this is that now .otf, .ttf, .woff, and .woff2 fonts are installed instead of just .otf fonts. Besides this the documentation now includes CHANGELOG.md and LICENSE.txt in addition to README.md which was previously included.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500553
base-commit: 68846ccb9d77c4750e9a1328c47f47ae52b6a9fc
