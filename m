From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [Backport release-25.11] fetchFrom{Forgejo,Codeberg}: init, treewide: fetchFromGitea -> fetchFromCodeberg, docs
Date: Sun, 08 Feb 2026 01:58:22 +0000
Message-ID: <488172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488172
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #483216.

The following missing packages are expected from the treewide diff:
- **pkgs/applications/editors/vim/plugins/non-generated/zig-vim/default.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/ar/arcan/sources.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/ca/cat9/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/ce/censor/package.nix**: Does not exist on release-25.11.
- **pkgs/by-name/cu/cunicu/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/du/durden/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/go/go-errorlint/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/go/gose/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/hx/hxtools/package.nix**: Fetched via fetchurl on release-25.11.
- **pkgs/by-name/ki/kitget/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/li/libHX/package.nix**: Fetched via fetchurl on release-25.11.
- **pkgs/by-name/li/libssc/package.nix**: Does not exist on release-25.11.
- **pkgs/by-name/me/mew/package.nix**: Does not exist on release-25.11.
- **pkgs/by-name/pa/pam_mount/package.nix**: Fetched via fetchurl on release-25.11.
- **pkgs/by-name/pc/pcapc/package.nix**: Fetched from GitLab on release-25.11.
- **pkgs/by-name/ph/phantom/package.nix**: Does not exist on release-25.11.
- **pkgs/by-name/rp/rpPPPoE/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/sq/sqlauncher/package.nix**: Does not exist on release-25.11.
- **pkgs/by-name/xa/xarcan/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/by-name/zi/zig-shell-completions/package.nix**: Fetched from GitHub on release-25.11.
- **pkgs/development/compilers/zig/generic.nix**: Fetched from GitHub on release-25.11.
- **pkgs/development/python-modules/fortune/default.nix**: Does not exist on release-25.11.
- **pkgs/development/python-modules/pydle/default.nix**: Does not exist on release-25.11.
- **pkgs/kde/third-party/krohnkite/default.nix**: Fetched from GitHub on release-25.11.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/488172
base-commit: ee1108552f54f7cb27cc2cf861fa81cc46a2bb70
