From: "mkdir700" <mkdir700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] uniclipboard: init at 0.16.0
Date: Mon, 29 Jun 2026 14:49:06 +0000
Message-ID: <536692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536692
X-GitHub-Login: mkdir700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds UniClipboard, an encrypted peer-to-peer clipboard sync desktop app. Homepage: https://uniclipboard.app

This packages the upstream x86_64 Linux AppImage using `appimageTools.wrapType2`.

AI/tooling disclosure: this PR was prepared with assistance from OpenAI Codex (GPT-5); the commits include `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Local checks completed before opening this draft:
- Confirmed no existing `pkgs/by-name/un/uniclipboard/package.nix` in Nixpkgs.
- Confirmed no existing open/closed UniClipboard PR in Nixpkgs search.
- Confirmed v0.16.0 is the latest stable UniClipboard release.
- Downloaded the upstream AppImage and verified the SHA256 hash used in the package.
- Inspected the AppImage payload for the desktop entry and icon paths used by the package.
- Ran `git diff --check`.

Still needed before marking ready for review:
- `nix-build -A uniclipboard` on x86_64-linux.
- Run `./result/bin/uniclipboard` and confirm the app starts.
- Run `nixpkgs-review rev HEAD` or equivalent.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/536692
base-commit: 64362435546190aecbd584a96038b3f4477886e9
