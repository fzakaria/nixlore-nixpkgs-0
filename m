From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txm: init at 0.1.4
Date: Sun, 12 Jul 2026 11:16:22 +0000
Message-ID: <541015.r4679940126@nixpkgs.nixlore.dev>
In-Reply-To: <541015@nixpkgs.nixlore.dev>
References: <541015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541015#pullrequestreview-4679940126
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new Nixpkgs package for **txm**, a Rust-based terminal math rendering engine, pinned to upstream release **v0.1.4**.

**Changes:**
- Introduces `pkgs/by-name/tx/txm/package.nix` using `rustPlatform.buildRustPackage`.
- Fetches the v0.1.4 GitHub release tag and provides both `src.hash` and `cargoHash`.
- Adds standard metadata (homepage/changelog/license/maintainer/mainProgram) and an `updateScript`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
