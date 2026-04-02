From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Thu, 02 Apr 2026 22:50:41 +0000
Message-ID: <506150.r4053560589@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#pullrequestreview-4053560589
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds MathWorks’ MATLAB Package Manager (`mpm`) as a new Nixpkgs package (currently limited to `aarch64-darwin`), and registers a new maintainer for it.

**Changes:**
- Introduce a new `mpm` package derivation that fetches and installs the upstream prebuilt binary.
- Add basic `passthru.tests` coverage (`--help` and `--version`).
- Add a new maintainer entry (`djmaxus`) to the maintainer list.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 4 comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/mp/mpm/package.nix | New `mpm` package definition + basic passthru tests for help/version. |
| maintainers/maintainer-list.nix | Adds `djmaxus` maintainer entry referenced by the new package. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
