From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 29 Apr 2026 20:27:32 +0000
Message-ID: <514826.r4200486724@nixpkgs.nixlore.dev>
In-Reply-To: <514826@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#pullrequestreview-4200486724
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `yb` Nix package from the legacy Python implementation (v0.1.0) to the upstream Rust rewrite (v0.4.2), including a new NixOS VM-based integration test for PIV functionality without requiring physical hardware.

**Changes:**
- Migrate packaging to `rustPlatform.buildRustPackage` with `cargoRoot = "rust"` and crate-scoped build/test flags.
- Install shell completions (bash/zsh/fish) and generate/install man pages via the `yb-gen-man` helper binary.
- Add `passthru.tests.integration` NixOS VM test using `pcscd` + `vsmartcard-vpcd` to exercise the full PIV stack.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
