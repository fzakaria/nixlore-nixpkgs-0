From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 16:36:29 +0000
Message-ID: <535319.rc3476039206@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476039206
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -93,14 +208,20 @@ in
> [...]
> -            type = lib.types.listOf format.type;
> +            type = lib.types.listOf yaml.type;
>              default = [ ];
>              description = ''
>                A list of scenarios specifications.
> 
> -              See <https://docs.crowdsec.net/docs/scenarios/intro> for details.
> +              See <https://docs.crowdsec.net/docs/next/log_processor/scenarios/create/> for details.

same question about versions vs. latest
