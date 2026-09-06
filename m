From: "Yulxon" <Yulxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rime-zhwiki: 20250823 -> 20260416
Date: Sun, 06 Sep 2026 16:54:46 +0000
Message-ID: <560604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560604
X-GitHub-Login: Yulxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `rime-zhwiki` from the 2025-08-23 snapshot to the 2026-04-16 snapshot.

Upstream publishes dated dictionary snapshots as release assets. The new `zhwiki-20260416.dict.yaml` snapshot is published under release `0.3.0`, so this updates the package version, download URL, and fixed-output hash.

Changelog: https://github.com/felixonmars/fcitx5-pinyin-zhwiki/releases/tag/0.3.0

Verification:

* Built successfully on `x86_64-linux` with `nix build .#rime-zhwiki`.
* Verified `result/share/rime-data/zhwiki.dict.yaml`; its size matches the upstream asset and its header and entries are intact.
* Obtained the hash with `nix-prefetch-url` and cross-checked it against the digest reported by the GitHub Releases API.
* This package installs only a dictionary data file and provides no binary files.
* No applicable NixOS tests, package tests, or function tests exist for this data-only update.
* The change was prepared with DeepSeek Harness using `deepseek-v4-flash`, manually reviewed, and disclosed in the commit's `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560604
base-commit: a64f43ec09c78d04cf00e68874e92b0b00d7c96b
