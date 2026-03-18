From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add openFirewall option
Date: Wed, 18 Mar 2026 02:17:28 +0000
Message-ID: <500388.rc2950473676@nixpkgs.nixlore.dev>
In-Reply-To: <500388.rc2945293836@nixpkgs.nixlore.dev>
References: <500388@nixpkgs.nixlore.dev> <500388.rc2945293836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500388#discussion_r2950473676
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -54,6 +54,14 @@ in
>          description = "Whether to enable Searx, the meta search engine.";
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to open the port in the firewall.

Updated in https://github.com/NixOS/nixpkgs/compare/57ca943ab1cc360cbe80173c8dc69fc3ac756c74..ae7e362967ff1ba2451c17cd59380ff7fa639a7f
