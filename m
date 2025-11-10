From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Mon, 10 Nov 2025 15:19:57 +0000
Message-ID: <460376.r3443809784@nixpkgs.nixlore.dev>
In-Reply-To: <460376@nixpkgs.nixlore.dev>
References: <460376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460376#pullrequestreview-3443809784
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `bitwarden-menu` package to the by-name directory structure, following nixpkgs conventions for organizing packages. The migration involves moving the package definition from `applications/misc/` to `by-name/bi/bitwarden-menu/` and removing its explicit reference from `all-packages.nix`.

Key changes:
- Migrated package definition to by-name structure
- Updated source to fetch from GitHub instead of PyPI
- Changed version to use unstable naming convention

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit package reference (no longer needed with by-name structure) |
| pkgs/by-name/bi/bitwarden-menu/package.nix | Relocated and updated package definition with new source and dependencies structure |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
