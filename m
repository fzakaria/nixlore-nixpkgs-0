From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Sun, 03 May 2026 09:55:26 +0000
Message-ID: <515904.rc3177937935@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3177400897@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3177400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3177937935
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,309 @@
> [...]
> +            default = 3128;
> +            example = 8080;
> +            description = "Port used for the squid proxy.";
> +          };
> +
> +        };
> +
> +        allowedDestinations = lib.mkOption {

:shrug: 

- `destinationsNotToRoute`
- `unroutedDestinations`
- `ignoredDestinations`
- `ignoreDestinations`
- `unhandledDestinations`
- `vanillaDestinations`
- `untouchedDestinations`
- `excludeDestinations`
