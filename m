From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sat, 17 Oct 2026 06:49:48 +0000
Message-ID: <575149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adapted from upstream's derivation. (https://git.madhouse-project.org/iocaine/nam-shub-of-enki/src/branch/main/nix/nam-shub-of-enki.nix)

The reasoning for including this in Nixpkgs is to use NSOE with Nixpkgs' Iocaine. Using the upstream flake will use their Iocaine directly, which is not cached.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] <del>aarch64-darwin</del> Not applicable.
- Tested, as applicable:
  - [ ] <del>Basic functionality of all binary files, usually in `./result/bin/`.</del> Not applicable.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. *This package has many self-tests. I don't think a separate package test is necessary.*
  - [ ] [NixOS tests] in [nixos/tests]. *Let me know if a NixOS test for this is desirable. I have not made any module changes, as I feel configuring NSOE is best left for the user.*
  - [ ] <del>Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.</del> Not applicable.
- Nixpkgs Release Notes
  - [ ] <del>Package update: when the change is major or breaking.</del> Not applicable.
- NixOS Release Notes
  - [ ] <del>Module addition: when adding a new NixOS module.</del> Not applicable.
  - [ ] <del>Module update: when the change is significant.</del> Not applicable.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575149
base-commit: 8aca007185623d727bd5b1e970e51d431af621d9
