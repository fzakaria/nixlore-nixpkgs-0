From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 06 Jul 2026 23:33:02 +0000
Message-ID: <539100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `age-plugin-se` from 0.1.4 to 0.2.1.

Upstream changes: [v0.1.4...v0.2.1](https://github.com/remko/age-plugin-se/compare/v0.1.4...v0.2.1).

Compatibility changes for nixpkgs Swift 5.10.1:
- run upstream's `patch-package-swift-legacy` target;
- keep `swift-crypto` local;
- use `ISO8601DateFormatter` only on Linux pending [upstream PR #21](https://github.com/remko/age-plugin-se/pull/21).

Related: #476072.

AI disclosure: prepared with assistance from OpenAI Codex (GPT-5) and reviewed by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539100
base-commit: ee372289870d993b36ee29d6f1a21991fa4aea03
