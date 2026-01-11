From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: include diff url in commit
Date: Sun, 11 Jan 2026 16:26:43 +0000
Message-ID: <479080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479080
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
follow up to https://github.com/NixOS/nixpkgs/pull/478858#issuecomment-3734205129

Example:

> - compress: 0-unstable-2026-01-05 → 0-unstable-2026-01-10
>   Compare: https://github.com/KKV9/compress.yazi/compare/c9c16d8eb3d8f15bea5d58419229529921c58c94...e6007f7c3f364cdb7146f5b6b282790948fb0bd6
> - mediainfo: 25.5.31-unstable-2026-01-01 → 25.5.31-unstable-2026-01-07
>   Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/90a165237447778109a281f5bfc8e7b73d371cd5...7cd6b042aba45367701e00819705bd0bac2c963c
> - mime-ext: 25.12.29-unstable-2025-12-30 → 25.12.29-unstable-2026-01-07
>   Compare: https://github.com/yazi-rs/plugins/compare/da5b69563c67717c4bb422c9c72cc0cb9baa0632...68f7d4898c19dcf50beda251f8143992c3e8371f
> - ouch: 0-unstable-2025-11-25 → 0-unstable-2026-01-09
>   Compare: https://github.com/ndtoan96/ouch.yazi/compare/cfb91404d3d83bcf7bbf90d689d226699b0e4147...594b8a2b246633d46b03a3261c9aebd1c4b5abf3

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479080
base-commit: e5cb718166eff35ec63a12edcff9192edb63b3b0
