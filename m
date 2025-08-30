From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 14:47:02 +0000
Message-ID: <438559.rc2311970134@nixpkgs.nixlore.dev>
In-Reply-To: <438559.rc2311924912@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.rc2311924912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311970134
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -104,9 +104,9 @@ let
> [...]
>              config.networking.primaryIPAddress != ""
>            ) "${config.networking.primaryIPAddress} ${hostnames}"
> -          + optionalString (config.networking.primaryIPv6Address != "") (
> -            "${config.networking.primaryIPv6Address} ${hostnames}"
> -          )
> +          + optionalString (
> +            config.networking.primaryIPv6Address != ""
> +          ) "${config.networking.primaryIPv6Address} ${hostnames}"

@inclyc would love to hear your opinion here.
