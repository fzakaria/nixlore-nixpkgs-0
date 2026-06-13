From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-05-04 -> 0-unstable-2026-06-05, chromium-hsts-preload-list: init at 151.0.7891.2
Date: Sat, 13 Jun 2026 21:15:59 +0000
Message-ID: <528042.rc3408618909@nixpkgs.nixlore.dev>
In-Reply-To: <528042.patch.0c81eaadca25@nixpkgs.nixlore.dev>
References: <528042@nixpkgs.nixlore.dev> <528042.patch.0c81eaadca25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528042#discussion_r3408618909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -34,26 +36,34 @@
> [...]
>    sdl3,
>    icu78,
>    simdjson,
>  }:
>  
> +let
> +  hstsPreloadData = fetchurl {
> +    url = "https://raw.githubusercontent.com/chromium/chromium/aa04f175415addb04bb78936b0d8b973fbd8ea61/net/http/transport_security_state_static.json";

Maybe we should make this its own package, it is also here https://github.com/NixOS/nixpkgs/blob/ce9ee2c1ae20f13348a36b3382de41227025caab/pkgs/by-name/li/libhsts/package.nix#L15
