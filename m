From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: migrate to by-name
Date: Mon, 10 Nov 2025 19:02:54 +0000
Message-ID: <460429.r3444720764@nixpkgs.nixlore.dev>
In-Reply-To: <460429@nixpkgs.nixlore.dev>
References: <460429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460429#pullrequestreview-3444720764
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `liquidwar` and `liquidwar5` packages from the legacy `pkgs/games/liquidwar/` directory structure to the new `pkgs/by-name/li/` organizational structure, which is the modern convention for Nix package organization.

**Key changes:**
- Removes old package references from `all-packages.nix`
- Creates new package definitions in `pkgs/by-name/li/liquidwar/` and `pkgs/by-name/li/liquidwar5/`
- Updates the `liquidwar` package to explicitly use `guile_2_0` instead of the generic `guile` parameter

### Reviewed Changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes old liquidwar and liquidwar5 package references |
| pkgs/by-name/li/liquidwar5/package.nix | Creates new package definition for liquidwar5 in the by-name structure |
| pkgs/by-name/li/liquidwar/package.nix | Creates new package definition for liquidwar (version 6) with explicit guile_2_0 dependency |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
