From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 21:58:11 +0000
Message-ID: <437310.rc2305379103@nixpkgs.nixlore.dev>
In-Reply-To: <437310.rc2304284676@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.rc2304284676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2305379103
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,959 @@
> [...]
> +            type = lib.types.submodule {
> +              options = {
> +                s00Raw = lib.mkOption {
> +                  type = lib.types.listOf format.type;
> +                  default = [ ];
> +                  description = ''
> +                    A list of stage s00-raw specifications. Most of the time, those are already included in the hub, but are presented here anyway.
> +                    See <https://docs.crowdsec.net/docs/parsers/intro> for details.

I added a blank line to the descriptions where there's a "See xyz for details". I think this is fine as a new paragraph.
