From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accuweather: migrate accuweather to by name
Date: Tue, 02 Dec 2025 14:42:55 +0000
Message-ID: <467146.r3530500120@nixpkgs.nixlore.dev>
In-Reply-To: <467146@nixpkgs.nixlore.dev>
References: <467146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467146#pullrequestreview-3530500120
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `accuweather` Python package from the traditional `pkgs/development/python-modules/` location to the standardized `pkgs/by-name/` directory structure, improving organization and consistency with modern Nixpkgs conventions.

**Key changes:**
- Relocated package from `pkgs/development/python-modules/accuweather/` to `pkgs/by-name/ac/accuweather/`
- Updated all Python dependencies to use explicit `python3Packages` prefix
- Corrected maintainers list syntax from `with lib.maintainers; [ jamiemagee ]` to `[ lib.maintainers.jamiemagee ]`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Removed obsolete reference to accuweather now that it's managed via by-name directory |
| pkgs/by-name/ac/accuweather/package.nix | Migrated package definition to by-name structure with updated dependency references using python3Packages prefix and corrected maintainers syntax |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
