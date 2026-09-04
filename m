From: "larry0x" <larry0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] wechat: 4.1.8.106-37335 -> 4.1.13.59-269627 for darwin; 4.1.1.4 -> 4.1.1.8 on linux
Date: Fri, 04 Sep 2026 03:32:52 +0000
Message-ID: <559740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559740
X-GitHub-Login: larry0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps WeChat to the latest, and adds me as a maintainer.

- darwin: `4.1.8.106-37335` -> `4.1.13.59-269627`
- linux: `4.1.1.4` -> `4.1.1.8`

## Supersedes #519235

#519235 has been a draft since 2026-05-12, and targets an older version (`4.1.9.51-38789`). Once this PR is merged, it can be closed.

## Maintainership

WeChat has not been updated here for 4+ months. I am a user of the package, and would like to help keep it up to date.

## Automation/AI disclosure

Claude Code (claude-opus-5) assisted with these commits. I reviewed every change and every verification result, and I am accountable for all of it.

## Verification

- All three hashes were reproduced with `nix store prefetch-file`.
- The darwin URL that `package.nix` builds is byte-for-byte the `<enclosure>` URL in the Sparkle feed, and the feed reports `sparkle:shortVersionString` `4.1.13.59` with `sparkle:version` `269627`.
- The Linux version was read out of the payload, not inferred from the file name: both AppImages carry the string `4.1.1.8` in `opt/wechat/wechat`.
- Both Wayback captures are identical in size to the files currently served from `dldir1v6.qq.com`, so `4.1.1.8` is still the current Linux build.
- `nix-build lib/tests/maintainers.nix` succeeds, and `nixfmt` plus `keep-sorted` report no changes.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559740
base-commit: e5ead30d0824debba629dcf0720abeddee57b7d6
