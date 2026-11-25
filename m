From: "sebastienrousseau" <sebastienrousseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] standards-sync: init at 0.0.15
Date: Wed, 25 Nov 2026 20:32:22 +0000
Message-ID: <593268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593268
X-GitHub-Login: sebastienrousseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Adds standards-sync, a command that keeps a set of coding-standards files (AGENTS.md and its siblings) identical across a workspace and dotfiles copies without overwriting a copy edited in place, and reports drift with diffs. Upstream: https://github.com/sebastienrousseau/standards (Apache-2.0 OR MIT). Built from the PyPI sdist (trusted publishing, PEP 740 attestations); the manpage and bash/zsh completions are generated from the argument parser in the build, and fish completions where shtab supports them.

- Built on platform:
  - [x] x86_64-linux (nix-build against nixos-26.05, in the upstream repository's CI, on every pull request)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable: the upstream sync tests run in the build (pytestCheckHook), and pythonImportsCheck
- [ ] Ran nixpkgs-review on this PR (no Nix on my machine; happy to address anything it finds)
- [x] Tested basic functionality of all binary files: standards-sync --help, the manpage
- [x] Formatted with nixfmt (checked in the upstream CI)
- [x] Fits CONTRIBUTING.md and pkgs/README.md (pkgs/by-name, maintainer added in its own commit)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593268
base-commit: ede7a10003f872beee3ec4f5a4fe3c1f85766d9c
