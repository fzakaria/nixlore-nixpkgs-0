From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 06 Jan 2026 00:25:26 +0000
Message-ID: <446307.rc2663173890@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2663173890
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,18 +88,99 @@ in
> [...]
> +            type = lib.types.str;
> +            default = "master";
>              description = ''
> -              A list of acquisition specifications, which define the data sources you want to be parsed.
> +              The git branch on which cscli is going to fetch configurations.
> 
> -              See <https://docs.crowdsec.net/docs/data_sources/intro> for details.
> +              See `https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#hub_branch` for more information.

style consistency: all other links in this file are formatted as `<url>`
