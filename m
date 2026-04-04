From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2026-04-03
Date: Sat, 04 Apr 2026 12:59:41 +0000
Message-ID: <506410.c4187083525@nixpkgs.nixlore.dev>
In-Reply-To: <506410@nixpkgs.nixlore.dev>
References: <506410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506410#issuecomment-4187083525
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506410 --package vimPlugins.hotpot-nvim`
Commit: `521990f26d5d4230ee3992d761263df55db0f4e9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.hotpot-nvim

---

Error logs: `x86_64-linux`

vimPlugins.hotpot-nvim
<pre>
======================================================
No successful require checks.

Require check failed for the following modules:
  - hotpot.health
  - hotpot.context
  - hotpot.command
  - hotpot.api
  - hotpot.ui
  - hotpot.lsp
  - hotpot.fennel
  - hotpot.util
  - hotpot.const
  - hotpot.autocmd
  - hotpot.vendor.fennel
  - hotpot

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
