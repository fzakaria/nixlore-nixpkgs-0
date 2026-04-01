From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base91: 0.1.0 -> 0.3.2
Date: Wed, 01 Apr 2026 08:57:18 +0000
Message-ID: <504523.r4042717620@nixpkgs.nixlore.dev>
In-Reply-To: <504523@nixpkgs.nixlore.dev>
References: <504523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504523#pullrequestreview-4042717620
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nix package definition for `base91` to switch from the original C implementation to the upstream Rust CLI release, including installation of generated man pages and shell completions.

**Changes:**
- Migrate derivation from `stdenv.mkDerivation` (C build) to `rustPlatform.buildRustPackage` (Cargo build).
- Add installation logic for clap-generated man page and bash/zsh/fish completions.
- Add `b91enc`/`b91dec` symlinks and update `meta` (description, changelog, mainProgram).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
