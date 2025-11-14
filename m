From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arx-libertatis: migrate to by-name
Date: Fri, 14 Nov 2025 15:44:44 +0000
Message-ID: <461613.r3465526562@nixpkgs.nixlore.dev>
In-Reply-To: <461613@nixpkgs.nixlore.dev>
References: <461613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461613#pullrequestreview-3465526562
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `arx-libertatis` package to the modern `pkgs/by-name` layout structure. The changes modernize the package definition by adopting current Nix packaging conventions.

- Relocated package from `pkgs/games/arx-libertatis/default.nix` to `pkgs/by-name/ar/arx-libertatis/package.nix`
- Converted to finalAttrs style and updated fetchFromGitHub syntax
- Replaced local lib bindings with explicit `lib.*` references throughout

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed manual package entry (now auto-exposed via by-name) |
| pkgs/by-name/ar/arx-libertatis/package.nix | Modernized package definition with finalAttrs style, explicit lib references, and updated Qt dependency handling |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
