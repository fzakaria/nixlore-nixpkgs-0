From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 19:57:34 +0000
Message-ID: <456989.rc2535351151@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2533248263@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2533248263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2535351151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -126,49 +117,136 @@ in
> [...]
>  
> -      user = lib.mkOption {
> -        type = lib.types.str;
> -        default = name;
> -        description = "User account under which MPD runs.";
> +      openFirewall = lib.mkOption {
> +        type = lib.types.bool;
> +        default = lib.elem cfg.settings.bind_to_address [

> I think I would prefer to just note it in `bind_to_address` instead.

Me too, done!
