From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] electron_42: init at 42.1.0, electron_{39,40,41}: updates
Date: Wed, 06 May 2026 10:42:17 +0000
Message-ID: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/electron/electron/releases/tag/v42.0.0
https://github.com/electron/electron/releases/tag/v42.0.1
https://github.com/electron/electron/releases/tag/v42.1.0

https://github.com/electron/electron/releases/tag/v41.4.0
https://github.com/electron/electron/releases/tag/v41.5.0
https://github.com/electron/electron/releases/tag/v41.5.1
https://github.com/electron/electron/releases/tag/v41.5.2
https://github.com/electron/electron/releases/tag/v41.6.0
https://github.com/electron/electron/releases/tag/v41.6.1

https://github.com/electron/electron/releases/tag/v40.9.3
https://github.com/electron/electron/releases/tag/v40.10.0

https://github.com/electron/electron/releases/tag/v39.8.10

Thanks to @yuyuyureka for helping me fix `missing-hashes.json` for `yarn-berry-fetcher` in the update script..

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517263
base-commit: 044fe6ad3c559cefc4f342b7b692f893441dbeab
