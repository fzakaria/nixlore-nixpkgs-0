From: "jordycoding" <jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sat, 14 Feb 2026 22:20:46 +0000
Message-ID: <487681.rc2808008792@nixpkgs.nixlore.dev>
In-Reply-To: <487681.rc2800448902@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.rc2800448902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2808008792
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
> @@ -0,0 +1,321 @@
> [...]
> +          type = types.nullOr types.port;
> +          default = null;
> +          description = ''
> +            The port used by MySQL.
> +          '';
> +        };
> +      };
> +      settings = mkOption {

my bad, I only added it to database apparently. Added it to settings now too
