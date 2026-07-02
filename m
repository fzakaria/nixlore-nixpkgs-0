From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qst: init at 0.10.0
Date: Thu, 02 Jul 2026 04:39:10 +0000
Message-ID: <537663.r4614549541@nixpkgs.nixlore.dev>
In-Reply-To: <537663@nixpkgs.nixlore.dev>
References: <537663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537663#pullrequestreview-4614549541
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nixpkgs package for `qst` (a Rust CLI quick script tool) using the `pkgs/by-name` layout, and registers the upstream author as a Nixpkgs maintainer.

**Changes:**
- Introduce `pkgs/by-name/qs/qst/package.nix` packaging `qst` v0.10.0 via `rustPlatform.buildRustPackage` + `fetchCrate`.
- Add `GitanElyon` to `maintainers/maintainer-list.nix` and reference that maintainer in the new package metadata.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/qs/qst/package.nix | New Rust package definition for `qst` 0.10.0, including source hashes, update script, and metadata. |
| maintainers/maintainer-list.nix | Adds a new maintainer entry for `GitanElyon`. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
