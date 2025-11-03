From: "xamcost" <xamcost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.octo-nvim
Date: Mon, 03 Nov 2025 14:46:49 +0000
Message-ID: <450686.c3480931367@nixpkgs.nixlore.dev>
In-Reply-To: <450686@nixpkgs.nixlore.dev>
References: <450686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450686#issuecomment-3480931367
X-GitHub-Login: xamcost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I'm encountering the same issue when trying to build `octo-nvim` in a Nixvim config using:

```nix
    extraPlugins = [
      pkgs.vimPlugins.img-clip-nvim
      (pkgs.vimUtils.buildVimPlugin {
        name = "octo-nvim";
        src = pkgs.fetchFromGitHub {
          owner = "pwntester";
          repo = "octo.nvim";
          rev = "master";
          hash = "sha256-qltSM2lQkDTtMGzjfm5cquS9fFwrRqkv1PTtZrdBtLA=";
        };
      })
    ];
```
