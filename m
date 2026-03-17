From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deprecate neovimUtils.makeNeovimConfig
Date: Tue, 17 Mar 2026 17:55:08 +0000
Message-ID: <499573.rc2948566953@nixpkgs.nixlore.dev>
In-Reply-To: <499573.patch.0ae3b043e9fb@nixpkgs.nixlore.dev>
References: <499573@nixpkgs.nixlore.dev> <499573.patch.0ae3b043e9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499573#discussion_r2948566953
X-GitHub-Login: mrcjkb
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

`wrapperArgs` no longer passed in here (see https://github.com/NixOS/nixpkgs/pull/499573#discussion_r2948564980)
