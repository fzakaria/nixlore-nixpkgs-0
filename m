From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sail: 0.6.5 -> 0.6.6
Date: Wed, 08 Jul 2026 06:46:31 +0000
Message-ID: <539480.r4651575634@nixpkgs.nixlore.dev>
In-Reply-To: <539480@nixpkgs.nixlore.dev>
References: <539480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539480#pullrequestreview-4651575634
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs packaging for LakeHQ Sail and its Python bindings (pysail) to the 0.6.6 upstream release.

**Changes:**
- Bump `pysail` from 0.6.5 → 0.6.6 and refresh source + Cargo vendor hashes.
- Bump `sail` from 0.6.5 → 0.6.6 and refresh source + Cargo hashes.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/development/python-modules/pysail/default.nix | Version bump to 0.6.6 with updated `fetchFromGitHub` + vendored Cargo hash. |
| pkgs/by-name/sa/sail/package.nix | Version bump to 0.6.6 with updated `fetchFromGitHub` + `cargoHash`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
