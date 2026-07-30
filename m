From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymp4: init at 1.4.0
Date: Thu, 30 Jul 2026 14:34:09 +0000
Message-ID: <547409.r4819898429@nixpkgs.nixlore.dev>
In-Reply-To: <547409@nixpkgs.nixlore.dev>
References: <547409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547409#pullrequestreview-4819898429
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds `pymp4` (the `devine-dl/pymp4` fork) as a new Python package in nixpkgs so it can be consumed by downstream packages like `pywidevine`.

**Changes:**
- Introduce a new Python module package derivation for `pymp4` (PEP 517 / Poetry-based).
- Expose the package in `python-packages.nix` as `python3Packages.pymp4`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Adds `pymp4` to the Python package set. |
| pkgs/development/python-modules/pymp4/default.nix | New derivation for building the `devine-dl/pymp4` fork with `construct` as a dependency. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
