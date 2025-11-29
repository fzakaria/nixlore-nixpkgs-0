From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comet-gog: add comet-gog_heroic variant
Date: Sat, 29 Nov 2025 16:14:24 +0000
Message-ID: <466302.r3520749057@nixpkgs.nixlore.dev>
In-Reply-To: <466302@nixpkgs.nixlore.dev>
References: <466302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466302#pullrequestreview-3520749057
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request refactors the `comet-gog_heroic` package definition by moving it from `all-packages.nix` to the modern `pkgs/by-name` directory structure, following documented conventions for package variants.

- Removes direct `callPackage` invocation from `all-packages.nix`
- Creates a new dedicated package file using the `.override` pattern to set `comet-gog_kind = "heroic"`
- Leverages automatic package discovery in the `pkgs/by-name` structure

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removes the inline definition of `comet-gog_heroic`, now handled by the by-name structure |
| pkgs/by-name/co/comet-gog_heroic/package.nix | Adds new variant package that overrides `comet-gog` with `comet-gog_kind = "heroic"` |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
