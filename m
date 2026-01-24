From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-01-24
Date: Sat, 24 Jan 2026 22:25:16 +0000
Message-ID: <483481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483481
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- compress: 0-unstable-2026-01-10 → 25.12.29-unstable-2026-01-24
  Compare: https://github.com/KKV9/compress.yazi/compare/e6007f7c3f364cdb7146f5b6b282790948fb0bd6...cb6e8ec0141915dc319ccd6b904dcd2f03502576
- diff: 25.2.7-unstable-2025-12-31 → 26.1.22-unstable-2026-01-24
  Compare: https://github.com/yazi-rs/plugins/compare/398796d88fee7bf9c99c4dc29089b865d4f47722...6c71385af67c71cb3d62359e94077f2e940b15df
- lsar: 25.5.31-unstable-2025-12-31 → 26.1.22-unstable-2026-01-24
  Compare: https://github.com/yazi-rs/plugins/compare/398796d88fee7bf9c99c4dc29089b865d4f47722...6c71385af67c71cb3d62359e94077f2e940b15df
- mediainfo: 25.5.31-unstable-2026-01-07 → 25.5.31-unstable-2026-01-24
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/7cd6b042aba45367701e00819705bd0bac2c963c...ae2a1f18feb55ea9148032ce247109f2303ddbfd
- piper: 25.9.15-unstable-2026-01-12 → 26.1.22-unstable-2026-01-24
  Compare: https://github.com/yazi-rs/plugins/compare/c179ea49753b3a784935986d36b077a6df24bdb3...6c71385af67c71cb3d62359e94077f2e940b15df
- recycle-bin: 0-unstable-2026-01-04 → 0-unstable-2026-01-17
  Compare: https://github.com/uhs-robert/recycle-bin.yazi/compare/69d7d4ce9e102b9249166c8ea783cfd24bdf7bb4...fa687116c46a784e664ef96619b32abf51f29b06
- vcs-files: 25.12.29-unstable-2026-01-06 → 26.1.22-unstable-2026-01-24
  Compare: https://github.com/yazi-rs/plugins/compare/4e5590280db0de5f130bf377e9c32a202110f575...6c71385af67c71cb3d62359e94077f2e940b15df

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/483481
base-commit: d8ea04992a6efa3d75f06d0c05c91236dbc323f1
