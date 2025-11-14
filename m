From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc: migrate to by-name
Date: Fri, 14 Nov 2025 16:36:24 +0000
Message-ID: <461630.r3465778004@nixpkgs.nixlore.dev>
In-Reply-To: <461630@nixpkgs.nixlore.dev>
References: <461630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461630#pullrequestreview-3465778004
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates the `asc` package to the `pkgs/by-name` directory structure, following Nixpkgs' organizational conventions. The migration includes modernizing the package definition by using the newer `hash` attribute and making explicit `lib` references.

- Relocated package from `pkgs/games/asc/default.nix` to `pkgs/by-name/as/asc/package.nix`
- Updated hash format from `sha256` to `hash` attribute
- Replaced `with lib` scope with explicit `lib.*` references

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed manual package entry since by-name automatically exposes packages |
| pkgs/by-name/as/asc/package.nix | Modernized package definition with explicit lib references and updated hash format |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
