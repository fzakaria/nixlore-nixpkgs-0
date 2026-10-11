From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protolens: init at 0.3.4
Date: Sun, 11 Oct 2026 18:16:17 +0000
Message-ID: <572911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572911
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `protolens`, an interactive terminal viewer for binary protobuf
messages: it shows a message as a tree, decoded with or without its
schema, and lets you navigate it, inspect each field's bytes and extract
them. It can also export a node non-interactively (`protolens <blob>
export <path>`).
Changelog: https://github.com/douzebis/prototools/blob/v0.3.4/CHANGELOG.md

The third prototools CLI, after `prototext` (#572580) and `protoscan`
(#572904), with the same recipe shape (same repository and `Cargo.lock`,
built with `-p prototext-lens`, the crate's name on crates.io, where
`protolens` belongs to an unrelated project).

**The editor key.** protolens opens a type's declaration in the user's
own editor (`VISUAL`, then `EDITOR`), as git does, so the package
bundles no editor and no editor configuration, and has no options.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
  - (aarch64-linux and aarch64-darwin: built and tested by upstream CI with
    this recipe, against nixos-26.05 rather than master.)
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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI disclosure

This package was prepared with Claude Code (Claude Opus 5.5): the recipe,
the upstream changes it relies on, the commit message and this description
were drafted with it and reviewed by me, the maintainer, who is
responsible for them. The commit carries an `Assisted-by:` trailer.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572911
base-commit: 2ebb5e07650b0d0cc7bcbe22f4fc4b561572b87f
