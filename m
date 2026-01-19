From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafetch: migrate to pkgs/by-name
Date: Mon, 19 Jan 2026 01:45:14 +0000
Message-ID: <481496.r3675996305@nixpkgs.nixlore.dev>
In-Reply-To: <481496@nixpkgs.nixlore.dev>
References: <481496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481496#pullrequestreview-3675996305
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR migrates the `yafetch` package to the `pkgs/by-name` directory structure and modernizes its package definition. The migration improves package organization by following Nixpkgs' preferred structure for new packages.

**Changes:**
- Moved package from `pkgs/tools/misc/yafetch/default.nix` to `pkgs/by-name/ya/yafetch/package.nix`
- Updated package definition to use `clangStdenv` directly and the finalAttrs pattern
- Removed explicit `callPackage` override from `all-packages.nix`

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed explicit `yafetch` package definition since it's now auto-discovered from `pkgs/by-name` |
| pkgs/tools/misc/yafetch/default.nix | Modernized package definition with `clangStdenv`, finalAttrs pattern, and updated hash format |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
