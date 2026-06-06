From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fugit2-nvim: add gpgme as runtimeDeps
Date: Sat, 06 Jun 2026 09:48:30 +0000
Message-ID: <528513.c4638164995@nixpkgs.nixlore.dev>
In-Reply-To: <528513@nixpkgs.nixlore.dev>
References: <528513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528513#issuecomment-4638164995
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528513 --package vimPlugins.fugit2-nvim`
Commit: `e0494eafeb05a038bb84d4fba3a5f5ec65331172`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.fugit2-nvim

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.fugit2-nvim

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.fugit2-nvim

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.fugit2-nvim

---

vimPlugins.fugit2-nvim
<pre>structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pmcprcigf9i2wqfaf14r926dpkh04b17-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation vimplugin-fugit2.nvim-0.2.1-unstable-2026-05-24: ERROR: pattern local\ gpgme_library_path\ =\ \&quot;gpgme\&quot; doesn&#x27;t match anything in file &#x27;lua/fugit2/core/libgit2.lua&#x27;</pre>

---

vimPlugins.fugit2-nvim
<pre>copying path &#x27;/nix/store/pmcprcigf9i2wqfaf14r926dpkh04b17-source&#x27; from &#x27;https://nix-community.cachix.org&#x27;...
structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/pmcprcigf9i2wqfaf14r926dpkh04b17-source
source root is source
Running phase: patchPhase
substituteStream() in derivation vimplugin-fugit2.nvim-0.2.1-unstable-2026-05-24: ERROR: pattern local\ gpgme_library_path\ =\ \&quot;gpgme\&quot; doesn&#x27;t match anything in file &#x27;lua/fugit2/core/libgit2.lua&#x27;</pre>

---

vimPlugins.fugit2-nvim
<pre>copying path &#x27;/nix/store/sw40sh4dv08b4iysgql7jxas2ix2dgdz-luajit2.1-say-1.4.1-3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ip60lcqdb8mvbsl7yj0fb3lhjvvlmgiv-vimplugin-luajit2.1-nui.nvim-0.4.0-1-unstable-0.4.0-1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lyp39nav27hyja13381j717sncxk5dqh-vimplugin-luajit2.1-nvim-web-devicons-0.100-1-unstable-0.100-1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vx6jnyjm865n8m1iswk4hfmyiw3bdgl6-luajit2.1-luassert-1.9.0-1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ixmknq0hgaaavxiwjjfynnpwz1j1jv8r-neovim-unwrapped-0.12.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/i7vmvzyw3fa5h9xwg9lmq4g2nw38yhax-vimplugin-luajit2.1-plenary.nvim-scm-1-unstable-scm-1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/j935pmxbai5ayf3i3dijh3dxcfd6ipsn-vim-gen-doc-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/nf2h8g6wgn1sl6jh7avbc09qrh9myagw-neovim-require-check-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/81nhgnhk1801mgdwq4zk95ri9rlwk9z7-vim-command-check-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/pmcprcigf9i2wqfaf14r926dpkh04b17-source
source root is source
Running phase: patchPhase
substituteStream() in derivation vimplugin-fugit2.nvim-0.2.1-unstable-2026-05-24: ERROR: pattern local\ gpgme_library_path\ =\ \&quot;gpgme\&quot; doesn&#x27;t match anything in file &#x27;lua/fugit2/core/libgit2.lua&#x27;</pre>

---

vimPlugins.fugit2-nvim
<pre>copying path &#x27;/nix/store/w9vv7nr5srgbs6ygskcr30lf1jvf4pmk-libassuan-3.0.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4w72rdllb4w9gvw5klcmn3qm84nrfjf7-libgcrypt-1.11.2-lib&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vifpc1ws0mp6l14fnsll4jhd83nqq8ps-libksba-1.6.7&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/r2q3yi45c1ai1alrflb2qb463448lkag-cyrus-sasl-2.1.28&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4spj57yzp6zrxnawa6ns943kijhm0l5w-vimplugin-luajit2.1-plenary.nvim-scm-1-unstable-scm-1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/agaasmdvs36d0kq13vjzyplivdb5w5f4-pinentry-mac-1.1.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/33z2i8lallwh1pv8z2g5dr6srmi1zw0k-openldap-2.6.13&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cgh6iwzz5jgx9z5whka4vgj210i6npc6-gnupg-2.4.9&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/g8gqvab7yrg3d0maws2mb79yrxmkmphf-gpgme-2.0.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Sourcing vim-command-check-hook.sh
Using vimCommandCheckHook
Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/pmcprcigf9i2wqfaf14r926dpkh04b17-source
source root is source
Running phase: patchPhase
substituteStream() in derivation vimplugin-fugit2.nvim-0.2.1-unstable-2026-05-24: ERROR: pattern local\ gpgme_library_path\ =\ \&quot;gpgme\&quot; doesn&#x27;t match anything in file &#x27;lua/fugit2/core/libgit2.lua&#x27;</pre>
