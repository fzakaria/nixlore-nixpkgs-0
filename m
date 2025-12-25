From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unoconv: fix patch to remove all LooseVersion calls
Date: Thu, 25 Dec 2025 07:44:12 +0000
Message-ID: <474026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474026
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follows https://github.com/NixOS/nixpkgs/pull/471860 and updates the vendored patch to fully remove calls to distutils functions (i.e., `LooseVersion`).

The last successfully built version (`/nix/store/p8rlxxj6a0591p9k9ky68y58nvnqfd95-unoconv-0.9.0`, https://hydra.nixos.org/build/316981031) still has occurrences of `LooseVersion` in `.unconv-wrapped` whereas with this PR, no such occurrences remain.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR.
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474026
base-commit: 8dae1005a56dd600a9ce289933c18924f390243e
