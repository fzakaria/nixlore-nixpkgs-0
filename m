From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deprecate neovimUtils.makeNeovimConfig
Date: Wed, 25 Mar 2026 00:04:40 +0000
Message-ID: <499573.rc2985003937@nixpkgs.nixlore.dev>
In-Reply-To: <499573.rc2948566953@nixpkgs.nixlore.dev>
References: <499573@nixpkgs.nixlore.dev> <499573.rc2948566953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499573#discussion_r2985003937
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -204,26 +194,15 @@ let
> [...]
> -        inherit plugins;
> -        inherit extraName;
> -      };
>      in
>      wrapNeovimUnstable neovim (
> -      res
> +      attrs
>        // {

indeed I gotta fix
