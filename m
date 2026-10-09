From: "opdavies" <opdavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.vim-textobj-xmlattr: init at 0.1.1
Date: Fri, 09 Oct 2026 21:00:09 +0000
Message-ID: <572240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572240
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [vim-textobj-xmlattr](https://github.com/whatyouhide/vim-textobj-xmlattr), a vim-textobj-user text object for XML/HTML attributes. It pairs with the already-packaged `vim-textobj-user`-family plugins (`vim-textobj-entire`, `vim-textobj-line`, `vim-textobj-user`).

Note: the pinned tag (0.1.1) predates HEAD (2026-07) only slightly; a follow-up update will move it forward.

## Things done

- Built on platform(s): x86_64-linux
- Locally tested: `nix build .#vimPlugins.vim-textobj-xmlattr` produces a working plugin; text object works in a real Neovim session
- Adds a plugin to the vimPlugins set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572240
base-commit: 763c0d790c495678c4bef19faacd0299269c79cb
