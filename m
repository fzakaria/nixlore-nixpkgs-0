From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.{neovim-project,neovim-session-manager}: init
Date: Sat, 27 Jun 2026 20:07:18 +0000
Message-ID: <536100.c4821072487@nixpkgs.nixlore.dev>
In-Reply-To: <536100@nixpkgs.nixlore.dev>
References: <536100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536100#issuecomment-4821072487
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536100 --package vimPlugins.neovim-project`
Commit: `e1ff52db9051a3a3a5cdbee80ba7066d873226b8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.neovim-project

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.neovim-project

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.neovim-project

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.neovim-project

---

vimPlugins.neovim-project
<pre>Attempting to require module: neovim-project.utils.history
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: neovim-project.utils.history
Attempting to require module: neovim-project.utils.path
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: neovim-project.utils.path

======================================================
Require check succeeded for the following modules:
  - neovim-project.config
  - neovim-project
  - neovim-project.utils.history
  - neovim-project.utils.path
All lua modules were checked.

Require check failed for the following modules:
  - neovim-project.project

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.neovim-project
<pre>Attempting to require module: neovim-project.config
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: neovim-project.config
Attempting to require module: neovim-project
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Successfully required module: neovim-project

======================================================
Require check succeeded for the following modules:
  - neovim-project.utils.path
  - neovim-project.utils.history
  - neovim-project.config
  - neovim-project
All lua modules were checked.

Require check failed for the following modules:
  - neovim-project.project

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>

---

vimPlugins.neovim-project
<pre>https://cache.nixos.org/f15k8kpf1jvhyx9jqipw7dw8f3q4jakm.narinfo
https://nix-community.cachix.org/f15k8kpf1jvhyx9jqipw7dw8f3q4jakm.narinfo
https://temp-cache.nix-community.org/f15k8kpf1jvhyx9jqipw7dw8f3q4jakm.narinfo</pre>

---

vimPlugins.neovim-project
<pre>	[C]: in function &#x27;require&#x27;
	...eCheckHook/opt/testPlugin/lua/neovim-project/project.lua:4: in main chunk
	[C]: in function &#x27;require&#x27;
	[string &quot;:lua&quot;]:1: in main chunk
Entering Ex mode.  Type &quot;visual&quot; to go to Normal mode.
:Failed to require module: neovim-project.project

======================================================
Require check succeeded for the following modules:
  - neovim-project
  - neovim-project.utils.path
  - neovim-project.utils.history
  - neovim-project.config
All lua modules were checked.

Require check failed for the following modules:
  - neovim-project.project

Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
======================================================</pre>
