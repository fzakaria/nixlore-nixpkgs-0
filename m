From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] q4wine: migrate to by-name, modernize
Date: Wed, 14 Jan 2026 00:34:00 +0000
Message-ID: <479881.r3658412563@nixpkgs.nixlore.dev>
In-Reply-To: <479881@nixpkgs.nixlore.dev>
References: <479881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479881#pullrequestreview-3658412563
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `q4wine` package to the new `by-name` directory structure and modernizes its Qt dependencies by switching from individual Qt packages to the `kdePackages` set. This refactoring aligns the package with current Nixpkgs best practices for KDE/Qt applications.

**Changes:**
- Migrated package from `pkgs/applications/misc/q4wine/default.nix` to `pkgs/by-name/q4/q4wine/package.nix`
- Updated Qt dependencies to use `kdePackages` instead of individual Qt packages
- Modernized `stdenv.mkDerivation` to use the lambda-style `finalAttrs` pattern
- Updated `fetchFromGitHub` to use `tag` instead of `rev` and `hash` instead of `sha256`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed old q4wine registration as it's now auto-discovered via by-name |
| pkgs/by-name/q4/q4wine/package.nix | Migrated and modernized package definition with kdePackages and finalAttrs pattern |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
