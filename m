From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jadx: 1.5.5 -> 1.5.6
Date: Sun, 19 Jul 2026 05:29:45 +0000
Message-ID: <543418.r4730175466@nixpkgs.nixlore.dev>
In-Reply-To: <543418@nixpkgs.nixlore.dev>
References: <543418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543418#pullrequestreview-4730175466
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the nixpkgs `jadx` package to the upstream v1.5.6 release, refreshing the source hash, nix build patch, and the Gradle dependency lockfile used for offline/reproducible builds via `gradle.fetchDeps`.

**Changes:**
- Bump `jadx` from 1.5.5 to 1.5.6 and update the `fetchFromGitHub` hash.
- Refresh `nix-build.patch` to keep the Nix build adjustments aligned with upstream Gradle changes (notably around Windows/Launch4J and build tooling plugins).
- Regenerate `deps.json` to match the v1.5.6 dependency graph for `gradle.fetchDeps`.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/ja/jadx/package.nix | Version bump to 1.5.6 and updated source hash. |
| pkgs/by-name/ja/jadx/nix-build.patch | Updated patch to keep Nix build modifications applying cleanly against v1.5.6 sources. |
| pkgs/by-name/ja/jadx/deps.json | Updated Gradle dependency lockfile for reproducible/offline builds. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
