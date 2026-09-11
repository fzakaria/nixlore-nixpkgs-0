From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 11 Sep 2026 18:48:53 +0000
Message-ID: <535319.rc3992398723@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3476039919@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3476039919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3992398723
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -114,25 +235,26 @@ in
> [...]
> -                  type = lib.types.listOf format.type;
> +                  type = lib.types.listOf yaml.type;
>                    default = [ ];
>                    description = ''
>                      A list of stage s00-raw specifications. Most of the time, those are already included in the hub, but are presented here anyway.
> 
> -                    See <https://docs.crowdsec.net/docs/parsers/intro> for details.
> +                    See <https://docs.crowdsec.net/docs/next/log_processor/parsers/intro/#s00-raw> for details.

There isn't a consistent URL pattern sadly for the version and according to the discord server they only keep about the latest 3 versions of the docs around.
