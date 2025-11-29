From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-gui: migrate to by-name
Date: Sat, 29 Nov 2025 16:29:03 +0000
Message-ID: <466306.r3520752724@nixpkgs.nixlore.dev>
In-Reply-To: <466306@nixpkgs.nixlore.dev>
References: <466306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466306#pullrequestreview-3520752724
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `mtr` package from the legacy directory structure to the modern `by-name` organization pattern and introduces a separate `mtr-gui` variant.

**Key changes:**
- Move `mtr` from `pkgs/tools/networking/mtr/default.nix` to `pkgs/by-name/mt/mtr/package.nix`
- Add new `mtr-gui` package at `pkgs/by-name/mt/mtr-gui/package.nix` that overrides mtr with `withGtk = true`
- Remove inline definitions of both packages from `all-packages.nix`

### Reviewed changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the inline `mtr` and `mtr-gui` package definitions |
| pkgs/by-name/mt/mtr/package.nix | New location for the main mtr package with GTK support as an option |
| pkgs/by-name/mt/mtr-gui/package.nix | New separate package that overrides mtr with GTK enabled |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
