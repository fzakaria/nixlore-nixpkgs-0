From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xray: add extraSettingsFiles option
Date: Sat, 28 Nov 2026 06:00:54 +0000
Message-ID: <562600.rc4725762688@nixpkgs.nixlore.dev>
In-Reply-To: <562600.rc4719594483@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev> <562600.rc4719594483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600#discussion_r4725762688
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
> @@ -7,6 +7,76 @@
> [...]
>  
> +let
> +  validFormats = [
> +    "json"
> +    "yaml"
> +    "yml"
> +    "toml"
> +  ];

I agree that Xray supports this config format, though in reality it seems to be very rarely used.
