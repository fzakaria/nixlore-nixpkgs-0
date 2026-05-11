From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:24:26 +0000
Message-ID: <518902.r4260266172@nixpkgs.nixlore.dev>
In-Reply-To: <518902@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#pullrequestreview-4260266172
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Nixpkgs `freerouting` package from 2.2.2 to 2.2.3, aligning the source fetch and vendored Gradle dependencies with the new upstream release.

**Changes:**
- Bump `freerouting` version to 2.2.3 and update the source hash.
- Remove a `postPatch` workaround that stripped the rewrite-gradle plugin from `build.gradle`.
- Refresh `deps.json` to match the updated Gradle dependency set for v2.2.3.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 5 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/fr/freerouting/package.nix | Bumps version/hash and adjusts patching logic used during the build. |
| pkgs/by-name/fr/freerouting/deps.json | Updates the fixed-output dependency lockfile for Gradle dependency fetching. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
