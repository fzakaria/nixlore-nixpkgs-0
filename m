From: "grubmeshi" <grubmeshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Wed, 07 Oct 2026 14:07:54 +0000
Message-ID: <571333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333
X-GitHub-Login: grubmeshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [meshStack CLI](https://github.com/meshcloud/meshstack-cli) (`meshstack`), the command line interface for [meshStack](https://www.meshcloud.io/), a platform for cloud governance and platform engineering. It logs in to a meshStack and manages its objects (workspaces, building blocks and so on) from the terminal or a script. Apache-2.0.

Release: https://github.com/meshcloud/meshstack-cli/releases/tag/v0.10.0

Notes for reviewers:
- Upstream's `go.mod` requires Go 1.27, which is the default of `buildGoModule` now.
- `docs/demo` is a fake meshStack used to record the README demo, so it is excluded from the build.
- Shell completions for bash, fish and zsh are generated from the binary.
- `passthru.updateScript = nix-update-script { }`, so r-ryantm will keep the package updated.
- The maintainer is a meshcloud employee who maintains the upstream project.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This PR was prepared with help from Claude Code (Claude Opus 5.5 and Claude Fable 5.2). I reviewed the changes myself. The commits carry `Assisted-by:` trailers.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571333
base-commit: 2ce73a4fcc4517dc2296011ae77ae3dd6a6ada2a
