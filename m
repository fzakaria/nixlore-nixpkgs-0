From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: 0-unstable-2025-10-18 -> e8850c3-unstable-2025-10-20
Date: Mon, 20 Oct 2025 16:01:27 +0000
Message-ID: <453853.rc2445455410@nixpkgs.nixlore.dev>
In-Reply-To: <453853.patch.dca32142129f@nixpkgs.nixlore.dev>
References: <453853@nixpkgs.nixlore.dev> <453853.patch.dca32142129f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453853#discussion_r2445455410
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
> @@ -9,12 +9,12 @@
>    nix-update-script,
>  }:
>  let
> -  version = "0-unstable-2025-10-18";
> +  version = "e8850c3-unstable-2025-10-20";

I am pretty sure this is a bug and not a new convention. This replacement of `0-` happens even on nix-update 1.5.0 (released 2024-08-11)
