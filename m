From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.harpoon-lualine: init at 0-unstable-2025-07-28
Date: Sun, 31 May 2026 15:26:44 +0000
Message-ID: <526361.c4587150007@nixpkgs.nixlore.dev>
In-Reply-To: <526361@nixpkgs.nixlore.dev>
References: <526361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526361#issuecomment-4587150007
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > something like this??
> > ```nix
> >   lualine-harpoon = super.lualine-harpoon.overrideAttrs {
> >     dependencies = [ self.lualine-nvim ];
> >   };
> > ```
> 
> Yes, but please don't change anything else

i did `harpoon-lualine` since its the name of the package not `lualine-harpoon`, also are you sure dep should be `lualine`? i think it should be harpoon instead, based on the github repo:
https://github.com/letieu/harpoon-lualine#installation
