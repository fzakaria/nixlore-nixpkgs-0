From: "phinze" <phinze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins.gitportal-nvim: init at 2025-11-11
Date: Wed, 12 Nov 2025 00:52:19 +0000
Message-ID: <460818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460818
X-GitHub-Login: phinze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Things done

- [x] Built on platform(s)
   - [x] x86_64-linux
- [x] Tested, as applicable:
  - [x] Built the package successfully
  - [x] Verified all Lua modules load correctly
- [x] Tested basic functionality
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---

Add gitportal.nvim to vimPlugins.

**Plugin:** https://github.com/trevorhauter/gitportal.nvim

**Description:** A Neovim plugin that bridges Neovim and Git hosting platforms, enabling users to open files in browser with optional line ranges and open Git permalinks directly in Neovim.

**Testing:**
```bash
$ nix-build -A vimPlugins.gitportal-nvim
...
Successfully required module: gitportal
...
/nix/store/...-vimplugin-gitportal.nvim-2025-11-11
```

**Related:** This enables nixvim support via nix-community/nixvim#3935

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460818
base-commit: 09ff0219ba8fb1f5eed4e4787a386f3836da81e1
