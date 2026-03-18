From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add openFirewall option
Date: Wed, 18 Mar 2026 07:34:47 +0000
Message-ID: <500388.rc2951472912@nixpkgs.nixlore.dev>
In-Reply-To: <500388.rc2945293836@nixpkgs.nixlore.dev>
References: <500388@nixpkgs.nixlore.dev> <500388.rc2945293836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500388#discussion_r2951472912
X-GitHub-Login: drupol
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

Thank you, but can you please mention that `settings.server.port` must be set as well ?
