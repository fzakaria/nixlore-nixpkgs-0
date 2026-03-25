From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unvanquished: 0.55.3 -> 0.56.1
Date: Wed, 25 Mar 2026 17:01:28 +0000
Message-ID: <503434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503434
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux (no other platforms)
- Tested, as applicable:
  - [ ] <del>[NixOS tests] in [nixos/tests].</del>
  - [ ] <del>[Package tests] at `passthru.tests`.</del>
  - [ ] <del>Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.</del>
- [ ] <del>Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].</del>
  - tried running `nixpkgs-review`, it crashed because it was killed by the OOM. Note that CI passed and nothing depends on the package.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] <del>Package update: when the change is major or breaking.</del>
- NixOS Release Notes
  - [ ] <del>Module addition: when adding a new NixOS module.</del>
  - [ ] <del>Module update: when the change is significant.</del>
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

This is an update by the maintainer.

This PR should be backported to NixOS stable, since the game is really not fun without the latest version (can't play online). Please add the backport label to this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503434
base-commit: 8a1210ccece9e7b6be6df0c8513809cc7e8df23f
