From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 04 Apr 2026 05:58:08 +0000
Message-ID: <500939.r4058161243@nixpkgs.nixlore.dev>
In-Reply-To: <500939@nixpkgs.nixlore.dev>
References: <500939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500939#pullrequestreview-4058161243
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds `elm-watch` to `elmPackages`, providing a file-watching development tool for Elm that recompiles on changes and triggers browser reloads.

**Changes:**
- Introduces a new `buildNpmPackage` derivation for `elm-watch` (v1.2.6).
- Exposes the package in `pkgs/development/compilers/elm/default.nix` as `elmPackages.elm-watch`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| `pkgs/development/compilers/elm/packages/elm-watch/default.nix` | New Nix derivation for building and installing `elm-watch` from GitHub via `buildNpmPackage`. |
| `pkgs/development/compilers/elm/default.nix` | Adds `elm-watch` to the Elm package scope so it’s available as `elmPackages.elm-watch`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
