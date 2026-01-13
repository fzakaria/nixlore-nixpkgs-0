From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-desktop: migrate to by-name and switch to kdePackages Qt stack
Date: Tue, 13 Jan 2026 00:56:51 +0000
Message-ID: <479538.r3653339355@nixpkgs.nixlore.dev>
In-Reply-To: <479538@nixpkgs.nixlore.dev>
References: <479538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479538#pullrequestreview-3653339355
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request migrates the `jellyfin-desktop` package to Nixpkgs' by-name directory structure and updates its Qt dependencies to use the `kdePackages` set for better consistency with other KDE/Qt applications.

**Changes:**
- Relocated package definition to the by-name directory structure (`pkgs/by-name/je/jellyfin-desktop/package.nix`)
- Switched all Qt-related dependencies to use `kdePackages` instead of individual Qt packages
- Modernized the derivation to use `finalAttrs` pattern instead of `rec`

### Reviewed changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed manual `jellyfin-desktop` reference, now auto-discovered from by-name directory |
| pkgs/applications/video/jellyfin-desktop/default.nix | Updated to use `kdePackages` for Qt dependencies and modernized derivation pattern with `finalAttrs` |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
