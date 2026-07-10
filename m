From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smux: 0.3.1 -> 0.4.0
Date: Fri, 10 Jul 2026 12:26:41 +0000
Message-ID: <540314.r4671345951@nixpkgs.nixlore.dev>
In-Reply-To: <540314@nixpkgs.nixlore.dev>
References: <540314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540314#pullrequestreview-4671345951
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Bumps the `smux` Nix package to the upstream `v0.4.0` release, updating the source and vendored dependency hashes so `buildRustPackage` can fetch and build the new version.

**Changes:**
- Updated `version` from `0.3.1` to `0.4.0`.
- Updated `fetchFromGitHub` source `hash` for the new tag.
- Updated `cargoHash` for the refreshed Cargo dependency vendor tree.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
