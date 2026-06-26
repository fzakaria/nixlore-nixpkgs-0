From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift: init at 0.4.3
Date: Fri, 26 Jun 2026 04:14:25 +0000
Message-ID: <535471.r4576635011@nixpkgs.nixlore.dev>
In-Reply-To: <535471@nixpkgs.nixlore.dev>
References: <535471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535471#pullrequestreview-4576635011
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new nixpkgs package definition for the Rift tiling window manager (Rust, macOS/Darwin-only), including a basic `--help` passthru test to sanity-check the produced binaries.

**Changes:**
- Introduces `pkgs/by-name/ri/rift/package.nix` packaging Rift v0.4.3 via `rustPlatform.buildRustPackage`.
- Adds a simple `passthru.tests.help` that runs `rift --help` and `rift-cli --help`.
- Declares core `meta` fields (description/homepage/changelog/mainProgram/platforms).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
