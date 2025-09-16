From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage_1: 1.2.0 -> 1.3.0, garage_2: 2.0.0 -> 2.1.0, garage_0_9: remove
Date: Tue, 16 Sep 2025 13:29:25 +0000
Message-ID: <443428.rc2352523916@nixpkgs.nixlore.dev>
In-Reply-To: <443428.patch.703829ee2089@nixpkgs.nixlore.dev>
References: <443428@nixpkgs.nixlore.dev> <443428.patch.703829ee2089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443428#discussion_r2352523916
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -31,12 +30,6 @@ let
>          inherit hash;
>        };
>  
> -      postPatch = ''
> -        # Starting in 0.9.x series, Garage is using mold in local development
> -        # and this leaks in this packaging, we remove it to use the default linker.
> -        rm .cargo/config.toml || true

This file is no longer upstream.
