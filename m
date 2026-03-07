From: "yihanwu1024" <yihanwu1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] android-studio: Refactor files to handle new API
Date: Sat, 07 Mar 2026 10:44:19 +0000
Message-ID: <497513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497513
X-GitHub-Login: yihanwu1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 months ago, Google changed the URL format of Android Studio downloads. The URLs are now unpredictable and must be written in `default.nix`.

This is the first part of a 2-part PR. The next part will address `update.sh`.

## Things done

- Refactor `default.nix` and `common.nix` to pass download URLs.
- Manually update Android Studio versions to latest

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497513
base-commit: 2a48194740914ded12e47f7403441696cf92382a
