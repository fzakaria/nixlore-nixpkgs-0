From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Tue, 03 Feb 2026 15:48:58 +0000
Message-ID: <486589.r3746054581@nixpkgs.nixlore.dev>
In-Reply-To: <486589@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#pullrequestreview-3746054581
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Introduces a new Nixpkgs package `forgejo-mcp` (a Model Context Protocol server for interacting with Forgejo/Codeberg REST APIs), built as a Go module.

**Changes:**
- Adds a new `buildGoModule` package for `forgejo-mcp` at version `2.4.2`, fetched from Codeberg via `fetchFromGitea`.
- Configures Go module vendoring via `vendorHash` and strips binaries with `ldflags = [ "-s" "-w" ]`.
- Adds basic metadata including description, homepage, MIT license, maintainer `malik`, and `mainProgram = "forgejo-mcp"`, plus a `passthru.updateScript` using `nix-update-script`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
