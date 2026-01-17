From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ii: migrate to by-name
Date: Sat, 17 Jan 2026 02:34:10 +0000
Message-ID: <480885.r3673406019@nixpkgs.nixlore.dev>
In-Reply-To: <480885@nixpkgs.nixlore.dev>
References: <480885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480885#pullrequestreview-3673406019
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `ii` IRC client package to the modern `by-name` directory structure and updates its packaging style to follow current conventions.

**Changes:**
- Moved package definition from `pkgs/applications/networking/irc/ii/` to `pkgs/by-name/ii/ii/`
- Updated to use lambda-style derivation with `finalAttrs` pattern
- Modernized hash attribute name from `sha256` to `hash`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| `pkgs/top-level/all-packages.nix` | Removed explicit `ii` package entry as it will now be auto-discovered from `by-name` |
| `pkgs/by-name/ii/ii/package.nix` | New package location with modernized derivation using `gccStdenv.mkDerivation`, `finalAttrs` pattern, and updated hash attribute |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
