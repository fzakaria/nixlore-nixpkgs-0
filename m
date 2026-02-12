From: "NooNameR" <NooNameR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update cross-seed 6.13.5 -> 6.13.6
Date: Thu, 12 Feb 2026 17:10:21 +0000
Message-ID: <489850.rc2800066894@nixpkgs.nixlore.dev>
In-Reply-To: <489850.patch.f04ace391231@nixpkgs.nixlore.dev>
References: <489850@nixpkgs.nixlore.dev> <489850.patch.f04ace391231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489850#discussion_r2800066894
X-GitHub-Login: NooNameR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/cross-seed.nix b/nixos/modules/services/torrent/cross-seed.nix
> @@ -105,7 +105,7 @@ in
>            };
>  
>            outputDir = mkOption {
> -            type = types.path;
> +            type = types.nullOr types.path;

it is recommended not to use `outputDir` anymore by docs: https://www.cross-seed.org/docs/basics/options#outputdir
