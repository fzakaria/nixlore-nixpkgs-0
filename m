From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysail: init at 0.6.4
Date: Wed, 10 Jun 2026 16:41:27 +0000
Message-ID: <530421.r4469770893@nixpkgs.nixlore.dev>
In-Reply-To: <530421@nixpkgs.nixlore.dev>
References: <530421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530421#pullrequestreview-4469770893
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Adds a new Python package expression for `pysail` (Rust/maturin-based bindings) and exposes it in the top-level Python package set.

**Changes:**
- Added `pysail` to `pkgs/top-level/python-packages.nix`, wiring in a `protoc` dependency.
- Introduced a new Nix expression for building `pysail` from GitHub using `maturinBuildHook` and vendored Cargo deps.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 3 comments.

| File | Description |
| ---- | ----------- |
| pkgs/top-level/python-packages.nix | Exposes the new `pysail` package and passes a `protoc` provider. |
| pkgs/development/python-modules/pysail/default.nix | Defines the `pysail` Python derivation (Rust/maturin build, metadata, passthru tests). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
