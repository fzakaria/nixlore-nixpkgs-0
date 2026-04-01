From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 08:44:28 +0000
Message-ID: <504327.r4042643057@nixpkgs.nixlore.dev>
In-Reply-To: <504327@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#pullrequestreview-4042643057
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `yb` package from the original Python implementation (v0.1.0) to the upstream Rust rewrite (v0.4.2), including Rust build wiring, runtime dependencies, and an integration-style NixOS VM test for the PIV stack.

**Changes:**
- Switches derivation to `rustPlatform.buildRustPackage` with `cargoRoot = "rust"` and pinned `cargoHash`.
- Installs runtime-generated shell completions and generates/manages man pages via `yb-gen-man`.
- Adds a `passthru.tests.integration` NixOS VM test using pcscd + virtual smart card tooling and a Rust harness test build.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
