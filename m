From: "clason" <clason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Fri, 26 Dec 2025 21:11:35 +0000
Message-ID: <470883.rc2648673253@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2628563001@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2628563001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2648673253
X-GitHub-Login: clason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,53 @@ self: super:
>  let
>    inherit (neovimUtils) grammarToPlugin;
>  
> -  overrides = prev: {
> +  buildQueries =

No, that is _not_ the plan. I just added this so people can use it to easily dogfood their own parser and queries. The sole purpose of the project (until the last shred is finally upstreamed and I can burn it in a fire) is to offer a set of curated **matching** parser and queries bundles.
