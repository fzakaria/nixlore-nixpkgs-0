From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-watch: init at 1.2.6
Date: Sat, 02 May 2026 10:48:02 +0000
Message-ID: <515825.r4214849393@nixpkgs.nixlore.dev>
In-Reply-To: <515825@nixpkgs.nixlore.dev>
References: <515825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515825#pullrequestreview-4214849393
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds `elm-watch` (a file-watching Elm build tool with browser reload) to the `elmPackages` scope, packaging it as a Node.js-based CLI via `buildNpmPackage`.

**Changes:**
- Introduce a new `elm-watch` package at version `1.2.6` (GitHub source + npm dependency vendoring).
- Expose `elm-watch` in `pkgs/development/compilers/elm/default.nix` under `elmPackages.elm-watch`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 2 comments.

| File | Description |
| ---- | ----------- |
| pkgs/development/compilers/elm/packages/elm-watch/default.nix | New Nix derivation for `elm-watch` using `buildNpmPackage` with a custom install + wrapper. |
| pkgs/development/compilers/elm/default.nix | Adds `elm-watch` to the `elmPackages` scope. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
