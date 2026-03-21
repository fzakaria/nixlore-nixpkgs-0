From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.importmagic: 0.1.7 -> 0.2.0; several improvements
Date: Sat, 21 Mar 2026 18:16:15 +0000
Message-ID: <502009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502009
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update from version 0.1.7 to 0.2.0
  - Changelog: https://github.com/alecthomas/importmagic/releases/tag/0.2.0
  - Diff: https://github.com/alecthomas/importmagic/compare/0.1.7...0.2.0
- The update also fixes the build of `python314Packages.importmagic`
  - Hydra: https://hydra.nixos.org/build/324634081/nixlog/1
  - Tracking: #475732
- Fetch `src` from [GitHub repo](https://github.com/alecthomas/importmagic)
- Migrate to `finalAttrs`
- Add `meta.changelog`
- Fix `meta.license`, see [upstream LICENSE](https://github.com/alecthomas/importmagic/blob/0.2.0/LICENSE)

## Things done

- Built on platform:
  - [x] x86_64-linux — `python3{12,13,14}Packages.importmagic`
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502009
base-commit: 62a71f1f0cec2695a6480512d0930cd5fa06ca98
