From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages.image-nvim: 1.3.0-1 -> 1.4.0
Date: Thu, 29 Jan 2026 18:29:26 +0000
Message-ID: <484742.rc2742970625@nixpkgs.nixlore.dev>
In-Reply-To: <484742.patch.6fda86789fdf@nixpkgs.nixlore.dev>
References: <484742@nixpkgs.nixlore.dev> <484742.patch.6fda86789fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484742#discussion_r2742970625
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -110,6 +110,8 @@ rec {
>      }
>    ) { };
>  
> +  image-nvim = callPackage ../development/lua-modules/image.nvim { };

```suggestion
  image-nvim = callPackage ../development/lua-modules/image-nvim { };
```
