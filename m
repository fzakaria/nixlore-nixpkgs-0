From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-flakes: declare default for nix.registry.*.from in option
Date: Fri, 06 Mar 2026 22:44:44 +0000
Message-ID: <497386.r3906416285@nixpkgs.nixlore.dev>
In-Reply-To: <497386@nixpkgs.nixlore.dev>
References: <497386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497386#pullrequestreview-3906416285
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Moves the default value for `nix.registry.<name>.from` into the option declaration so it shows up in generated documentation and has the intended (lower) default priority compared to explicit configuration.

**Changes:**
- Define `nix.registry.<name>.from` default directly in the `mkOption` for the registry submodule.
- Remove the previous `config.from = mkDefault { ... }`-based default.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
