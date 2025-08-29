From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion-nvim: update on 2025-08-29
Date: Fri, 29 Aug 2025 15:47:21 +0000
Message-ID: <438293.c3237488413@nixpkgs.nixlore.dev>
In-Reply-To: <438293@nixpkgs.nixlore.dev>
References: <438293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438293#issuecomment-3237488413
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438293 -p vimPlugins.codecompanion-nvim`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17328175922

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vimPlugins.codecompanion-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.codecompanion-nvim

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vimPlugins.codecompanion-nvim

---

Error logs: `x86_64-darwin`

vimPlugins.codecompanion-nvim
<pre>  - codecompanion.adapters.http.anthropic
  - codecompanion.adapters.acp.init
  - codecompanion.adapters.acp.gemini_cli
  - codecompanion.commands
  - codecompanion._extensions.init
  - codecompanion.actions.prompt_library
  - codecompanion.schema
  - codecompanion.types
  - codecompanion.acp.init
  - codecompanion.acp.prompt_builder
  - codecompanion.acp.methods
  - codecompanion.helpers.actions
  - legendary.extensions.codecompanion
All lua modules were checked.

Require check failed for the following modules:
  - codecompanion.providers.actions.fzf_lua

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vimPlugins.codecompanion-nvim

---

Error logs: `aarch64-darwin`

vimPlugins.codecompanion-nvim
<pre>  - codecompanion.adapters.http.anthropic
  - codecompanion.adapters.acp.init
  - codecompanion.adapters.acp.gemini_cli
  - codecompanion.commands
  - codecompanion._extensions.init
  - codecompanion.actions.prompt_library
  - codecompanion.schema
  - codecompanion.types
  - codecompanion.acp.init
  - codecompanion.acp.prompt_builder
  - codecompanion.acp.methods
  - codecompanion.helpers.actions
  - legendary.extensions.codecompanion
All lua modules were checked.

Require check failed for the following modules:
  - codecompanion.providers.actions.fzf_lua

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
