From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Thu, 16 Apr 2026 10:44:41 +0000
Message-ID: <510357.rc3092591755@nixpkgs.nixlore.dev>
In-Reply-To: <510357.rc3089754649@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.rc3089754649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3092591755
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -6436,12 +6436,12 @@ final: prev: {
> [...]
> +    version = "0.1-unstable-2026-04-10";
>      src = fetchFromGitHub {
>        owner = "ray-x";
>        repo = "guihua.lua";
> -      rev = "c4f1b5ee1a66dbcef0b2c5ee26e42b9757684f61";
> -      hash = "sha256-rl2Tp9ykVwNHldYQIwtIjgWx1RVFeYe4Feyhdf2bK34=";
> +      rev = "d178056728548ed8a99cce94de47b7500bd6889a";
> +      hash = "sha256-GkSUwoDHFu615eTRaN2hjZJPxWe+77JqO8mEJ2YsIgw=";

guihua [started to use weird underscore access](https://github.com/ray-x/guihua.lua/commit/00b4143c75a76239bb03c3ef06a3950d0a263d8b#diff-8b38186fd877b26b8d7338e63cbbbf2647c50e849aacf6d96eadbb669832d6cbR8) to `vim.treesitter`.  
I do not want to deal with that for now, so I reverted this chunk.
