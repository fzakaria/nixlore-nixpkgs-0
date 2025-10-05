From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: add edge IP version option
Date: Sun, 05 Oct 2025 21:02:19 +0000
Message-ID: <448934.rc2404666581@nixpkgs.nixlore.dev>
In-Reply-To: <448934.patch.f28474f8dfac@nixpkgs.nixlore.dev>
References: <448934@nixpkgs.nixlore.dev> <448934.patch.f28474f8dfac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448934#discussion_r2404666581
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -223,6 +223,19 @@ in
>                  };
>                };
>  
> +              edgeIPVersion = lib.mkOption {
> +                type = lib.types.str;
> +                default = "4";
> +                description = ''
> +                  Specifies the IP address version (IPv4 or IPv6) used to establish a connection between `cloudflared` and the Cloudflare global network. Available values are `auto`, `4`, and `6`.

Redundant to the type, if an enum is used.

```suggestion
                  Specifies the IP address version (IPv4 or IPv6) used to establish a connection between `cloudflared` and the Cloudflare global network.
```
