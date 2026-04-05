From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init vimPlugins.{duck-nvim,fluoromachine-nvim,nvim-ansible,nvim-dap-ruby}
Date: Sun, 05 Apr 2026 13:57:59 +0000
Message-ID: <506953.r4059501417@nixpkgs.nixlore.dev>
In-Reply-To: <506953@nixpkgs.nixlore.dev>
References: <506953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506953#pullrequestreview-4059501417
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds four new Neovim/Vim plugin derivations to the `vimPlugins` set, enabling use of LazyVim extras for Ruby (DAP) and Ansible while also packaging two additional plugins.

**Changes:**
- Added `duck.nvim` and `fluoromachine.nvim` to the plugin name source list.
- Added `nvim-ansible` and `nvim-dap-ruby` to the plugin name source list.
- Extended the auto-generated `vimPlugins` set with corresponding `buildVimPlugin` entries.

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/applications/editors/vim/plugins/vim-plugin-names | Adds 4 upstream plugin URLs to the generation input list. |
| pkgs/applications/editors/vim/plugins/generated.nix | Adds the 4 generated `buildVimPlugin` derivations (src rev/hash + metadata). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
