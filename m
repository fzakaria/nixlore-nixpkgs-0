From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 19:29:17 +0000
Message-ID: <469822.c3643466295@nixpkgs.nixlore.dev>
In-Reply-To: <469822@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#issuecomment-3643466295
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469822 --package vimPlugins.lsp-format-modifications-nvim`
Commit: `d7293b180b55fe4d038da14cd1d7afc9ecd8bed6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.lsp-format-modifications-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.lsp-format-modifications-nvim

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.lsp-format-modifications-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.lsp-format-modifications-nvim

---

Error logs: `x86_64-linux`

vimPlugins.lsp-format-modifications-nvim
<pre>	no file &#x27;/usr/local/lib/lua/5.1/loadall.so&#x27;
stack traceback:
	[C]: in function &#x27;require&#x27;
	...ons.nvim-2025-07-05/lua/lsp-format-modifications/vcs.lua:4: in main chunk
	[C]: in function &#x27;require&#x27;
	[string &quot;:lua&quot;]:1: in main chunk
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Failed to require module: lsp-format-modifications.vcs

======================================================
Require check succeeded for the following modules:
  - lsp-format-modifications.util
All lua modules were checked.

Require check failed for the following modules:
  - lsp-format-modifications
  - lsp-format-modifications.vcs

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `aarch64-linux`

vimPlugins.lsp-format-modifications-nvim
<pre>	...ns.nvim-2025-07-05/lua/lsp-format-modifications/init.lua:5: in main chunk
	[C]: in function &#x27;require&#x27;
	[string &quot;:lua&quot;]:1: in main chunk
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Failed to require module: lsp-format-modifications
Attempting to require module: lsp-format-modifications.util
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: lsp-format-modifications.util

======================================================
Require check succeeded for the following modules:
  - lsp-format-modifications.util
All lua modules were checked.

Require check failed for the following modules:
  - lsp-format-modifications.vcs
  - lsp-format-modifications

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `x86_64-darwin`

vimPlugins.lsp-format-modifications-nvim
<pre>	...ons.nvim-2025-07-05/lua/lsp-format-modifications/vcs.lua:4: in main chunk
	[C]: in function &#x27;require&#x27;
	[string &quot;:lua&quot;]:1: in main chunk
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Failed to require module: lsp-format-modifications.vcs
Attempting to require module: lsp-format-modifications.util
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: lsp-format-modifications.util

======================================================
Require check succeeded for the following modules:
  - lsp-format-modifications.util
All lua modules were checked.

Require check failed for the following modules:
  - lsp-format-modifications
  - lsp-format-modifications.vcs

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

Error logs: `aarch64-darwin`

vimPlugins.lsp-format-modifications-nvim
<pre>	...ons.nvim-2025-07-05/lua/lsp-format-modifications/vcs.lua:4: in main chunk
	[C]: in function &#x27;require&#x27;
	[string &quot;:lua&quot;]:1: in main chunk
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Failed to require module: lsp-format-modifications.vcs
Attempting to require module: lsp-format-modifications.util
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: lsp-format-modifications.util

======================================================
Require check succeeded for the following modules:
  - lsp-format-modifications.util
All lua modules were checked.

Require check failed for the following modules:
  - lsp-format-modifications
  - lsp-format-modifications.vcs

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
