From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthv1: 0.9.23 -> 1.3.2
Date: Mon, 22 Sep 2025 02:14:16 +0000
Message-ID: <443687.rc2366556197@nixpkgs.nixlore.dev>
In-Reply-To: <443687.r3250361040@nixpkgs.nixlore.dev>
References: <443687@nixpkgs.nixlore.dev> <443687.r3250361040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443687#discussion_r2366556197
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14025,7 +14025,7 @@ with pkgs;
>  
>    stuntrally = callPackage ../games/stuntrally { boost = boost183; };
>  
> -  synthv1 = libsForQt5.callPackage ../applications/audio/synthv1 { };
> +  synthv1 = callPackage ../applications/audio/synthv1 { };

Couldn't this package be moved to by-name now? Otherwise LGTM.
