From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.heirline-components-nvim: init at 2026-02-25
Date: Fri, 05 Jun 2026 09:27:45 +0000
Message-ID: <528312.r4435155923@nixpkgs.nixlore.dev>
In-Reply-To: <528312@nixpkgs.nixlore.dev>
References: <528312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528312#pullrequestreview-4435155923
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Adds the `heirline-components.nvim` Vim/Neovim plugin to the Nix vim plugins set and ensures it’s included in the plugin name registry for generation.

**Changes:**
- Added `Zeioth/heirline-components.nvim` to the `vim-plugin-names` source list.
- Added a generated `buildVimPlugin` derivation for `heirline-components.nvim` in `generated.nix`.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vim/plugins/vim-plugin-names | Registers the new plugin source URL so it participates in generation. |
| pkgs/applications/editors/vim/plugins/generated.nix | Introduces the generated Nix derivation for `heirline-components.nvim` (rev, hash, metadata). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
