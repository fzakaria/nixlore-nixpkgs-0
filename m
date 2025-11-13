From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckmarines: migrate to by-name
Date: Thu, 13 Nov 2025 16:27:41 +0000
Message-ID: <461297.r3460636391@nixpkgs.nixlore.dev>
In-Reply-To: <461297@nixpkgs.nixlore.dev>
References: <461297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461297#pullrequestreview-3460636391
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `duckmarines` package from `pkgs/games/duckmarines` (referenced in `all-packages.nix`) to the new `pkgs/by-name/du/duckmarines` directory structure.

- Removes the callPackage entry from `all-packages.nix`
- Updates the package to accept `love_0_10` as a direct parameter instead of `love`
- Maintains the same runtime behavior by consistently using `love_0_10` throughout the package

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the duckmarines callPackage entry as the package is now auto-discovered from pkgs/by-name |
| pkgs/by-name/du/duckmarines/package.nix | Updates parameter and all references from `love` to `love_0_10` to match the explicit version previously passed in all-packages.nix |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
