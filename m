From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freerouting: 2.1.0 -> 2.2.1
Date: Thu, 30 Apr 2026 06:14:25 +0000
Message-ID: <514956.r4202813405@nixpkgs.nixlore.dev>
In-Reply-To: <514956@nixpkgs.nixlore.dev>
References: <514956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514956#pullrequestreview-4202813405
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `freerouting` package from upstream v2.1.0 to v2.2.1, adjusting the Gradle build and runtime Java packaging to match the new release.

**Changes:**
- Bump `freerouting` to 2.2.1 (source hash update) and switch the Gradle build task/output layout accordingly.
- Move to JDK 25 for building and introduce a `jre25_minimal`-based runtime wrapper with an explicit module list.
- Regenerate Gradle dependency lockfile (`deps.json`) and add `Misaka13514` as a package maintainer (plus update maintainer display name).

### Reviewed changes

Copilot reviewed 2 out of 3 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/fr/freerouting/package.nix | Version bump + build/task/output adjustments; introduce minimal JRE wrapper and disable telemetry/contact defaults via patching. |
| pkgs/by-name/fr/freerouting/deps.json | Updated Gradle dependency lockfile for v2.2.1 build. |
| maintainers/maintainer-list.nix | Update maintainer display name for `Misaka13514`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
