From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 28 Nov 2025 20:03:59 +0000
Message-ID: <446307.rc2572408458@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2387979274@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2387979274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2572408458
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,9 +64,119 @@ in
> [...]
> +            type = lib.types.str;
> +            default = "master";
> +            description = ''
> +              The git branch on which cscli is going to fetch configurations.
> +
> +              See `https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#hub_branch` for more information.
> +            '';
> +            example = [

I replaced that with just a string now.
