From: "tnmt" <tnmt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roots: init at 0.4.1
Date: Wed, 29 Apr 2026 14:20:32 +0000
Message-ID: <514745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514745
X-GitHub-Login: tnmt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `roots`, a CLI tool for exploring multiple root directories (such as those in a monorepo project containing `package.json`, `go.mod`, `Cargo.toml`, etc.).

Upstream: https://github.com/k1LoW/roots
License: MIT

```console
$ roots
/path/to/repo
/path/to/repo/packages/foo
/path/to/repo/packages/bar
```

Maintainer: @tnmt (new maintainer entry added in this PR).

This contribution, including the package expression, the `test.nix` derivation, and earlier revisions of this PR description, was authored with assistance from Claude Code (Claude Opus 4.7). The output was reviewed, built, and tested locally before submission, and the commit carries an `Assisted-by:` trailer as required by the [automation/AI policy].

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514745
base-commit: ace7fd364b2d252995277bce7ed3678c9a022963
