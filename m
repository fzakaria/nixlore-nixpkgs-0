From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 17:49:24 +0000
Message-ID: <470883.rc2628010760@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628010760
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

I rebuilt my system on top of this PR, and now syntax highlighting is broken (not only in YAML). No idea why

(on the left is your PR, right is the current nixos-unstable)

https://github.com/user-attachments/assets/bd2698ec-6d94-4281-b83e-0868fbfd34f6

Installed using `nvim-treesitter.withAllGrammars`, config:
```lua
{
  {
    'nvim-treesitter',
    lazy = false,
  },
}
```
