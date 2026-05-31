From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.harpoon-lualine: init at 0-unstable-2025-07-28
Date: Sun, 31 May 2026 15:08:36 +0000
Message-ID: <526361.c4587105422@nixpkgs.nixlore.dev>
In-Reply-To: <526361@nixpkgs.nixlore.dev>
References: <526361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526361#issuecomment-4587105422
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to add the `lualine` dependency like this
> 
> https://github.com/NixOS/nixpkgs/blob/183cfa71568e398c8b419f9a763442344b352eda/pkgs/applications/editors/vim/plugins/overrides.nix#L2416-L2418

something like this??

```nix
  lualine-harpoon = super.lualine-harpoon.overrideAttrs {
    dependencies = [ self.lualine-nvim ];
  };
```
