From: "opdavies" <opdavies@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.filemarks-nvim: init at 1.6.0
Date: Fri, 09 Oct 2026 21:00:15 +0000
Message-ID: <572241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572241
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [filemarks.nvim](https://github.com/anoopkcn/filemarks.nvim), a Neovim plugin for persistent, project-scoped file and directory bookmarks. It requires Neovim 0.11 or later; no other runtime dependencies.

## Things done

- Built on platform(s): x86_64-linux
- Locally tested: `nix build .#vimPlugins.filemarks-nvim` passes the require checks; add/jump/list editor and directory marks (opened via oil) verified in a headless Neovim session
- Adds a plugin to the vimPlugins set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572241
base-commit: 4a4f4341c4b954f7f6d23787e1171474a971a74a
