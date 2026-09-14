From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.63.2 -> 0.64.0
Date: Mon, 14 Sep 2026 00:26:55 +0000
Message-ID: <562748.rc4001431496@nixpkgs.nixlore.dev>
In-Reply-To: <562748.rc4001157211@nixpkgs.nixlore.dev>
References: <562748@nixpkgs.nixlore.dev> <562748.rc4001157211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562748#discussion_r4001431496
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -19,18 +18,18 @@
>    plugins ? [ ],
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

thanks for that advice it makes a lot of sense, updated!
