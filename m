From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.31.0
Date: Sat, 21 Mar 2026 21:31:55 +0000
Message-ID: <502042.r3986883017@nixpkgs.nixlore.dev>
In-Reply-To: <502042@nixpkgs.nixlore.dev>
References: <502042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502042#pullrequestreview-3986883017
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR introduces a new Nixpkgs package for the upstream macOS maintenance CLI **mole-cleaner**, including its runtime asset layout/wrappers, and adds a new maintainer entry for the package.

**Changes:**
- Add `pkgs/by-name/mo/mole-cleaner` packaged via `buildGoModule`, installing upstream runtime assets under `libexec` and wrapping `mole`/`mo`.
- Add `passthru.updateScript` using `gitUpdater { rev-prefix = "V"; }` to follow upstream tag naming.
- Add `lib.maintainers.IanHollow` and set as `mole-cleaner` maintainer.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/mo/mole-cleaner/package.nix | New `mole-cleaner` derivation with libexec runtime layout, wrappers, install checks, and update script. |
| maintainers/maintainer-list.nix | Adds `IanHollow` maintainer entry used by the new package’s `meta.maintainers`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
