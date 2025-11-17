From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.pure-lua -> vimPlugins.moonlight
Date: Mon, 17 Nov 2025 15:43:06 +0000
Message-ID: <462405.rc2534586418@nixpkgs.nixlore.dev>
In-Reply-To: <462405.patch.d1a742be03a3@nixpkgs.nixlore.dev>
References: <462405@nixpkgs.nixlore.dev> <462405.patch.d1a742be03a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462405#discussion_r2534586418
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -28,6 +28,26 @@ let
>        n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
>      ) aliases;
>  
> +  warnAlias =

Oh, I thought it was there already. If it isn't, just use `lib.warnOnInstantiate`
