From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.31.0 -> 1.46.0
Date: Mon, 13 Jul 2026 20:15:52 +0000
Message-ID: <541583.r4688395386@nixpkgs.nixlore.dev>
In-Reply-To: <541583@nixpkgs.nixlore.dev>
References: <541583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541583#pullrequestreview-4688395386
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `mole-cleaner` Nix package to a newer upstream release, adjusts which entrypoints are exposed to users, and tightens Nix-specific behavior around self-management commands.

**Changes:**
- Bump `mole-cleaner` from 1.31.0 to 1.46.0 (source tag/hash + vendorHash).
- Expose only `mo` via a wrapper and add Nix-specific blocking for `update`/`remove`.
- Add a custom `checkPhase` to run upstream Go tests and adjust update automation + metadata (license/mainProgram).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
