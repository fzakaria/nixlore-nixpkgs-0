From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox-menu: migrate to pkgs/by-name
Date: Sat, 17 Jan 2026 16:39:38 +0000
Message-ID: <481086.r3674265804@nixpkgs.nixlore.dev>
In-Reply-To: <481086@nixpkgs.nixlore.dev>
References: <481086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481086#pullrequestreview-3674265804
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `openbox-menu` package to the modern `pkgs/by-name` directory structure while modernizing the package definition with the `finalAttrs` pattern and standardizing on the GCC toolchain.

**Changes:**
- Migrated package from `pkgs/applications/misc/openbox-menu/` to `pkgs/by-name/op/openbox-menu/`
- Modernized package definition to use `finalAttrs` pattern instead of `rec`
- Standardized build environment to consistently use `gccStdenv` throughout
- Updated hash format to modern SRI format

### Reviewed changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed manual package definition as it's now managed via by-name |
| pkgs/by-name/op/openbox-menu/package.nix | Migrated and modernized package definition with gccStdenv and finalAttrs pattern |
| pkgs/by-name/op/openbox-menu/000-enable-svg.patch | Migrated SVG support patch to new location |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
