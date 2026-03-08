From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiviewer-for-f1: 2.3.0 -> 2.6.0
Date: Sun, 08 Mar 2026 00:43:27 +0000
Message-ID: <497746.r3910321127@nixpkgs.nixlore.dev>
In-Reply-To: <497746@nixpkgs.nixlore.dev>
References: <497746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497746#pullrequestreview-3910321127
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `multiviewer-for-f1` package to the latest upstream release to restore functionality, and adds a new co-maintainer entry.

**Changes:**
- Bump `multiviewer-for-f1` from `2.3.0` to `2.6.0` (including new upstream download ID and SHA-256).
- Switch the release download host to `releases.multiviewer.app`.
- Add `philipp-tty` as a package maintainer and register them in `maintainers/maintainer-list.nix`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/mu/multiviewer-for-f1/package.nix | Updates version/ID/hash and points `src` to the new upstream releases host; adds `philipp-tty` to `meta.maintainers`. |
| maintainers/maintainer-list.nix | Adds the `philipp-tty` maintainer record (GitHub handle + GitHub ID). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
