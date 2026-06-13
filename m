From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-05-04 -> 0-unstable-2026-06-05, chromium-hsts-preload-list: init at 151.0.7891.2
Date: Sat, 13 Jun 2026 22:07:00 +0000
Message-ID: <528042.rc3408674743@nixpkgs.nixlore.dev>
In-Reply-To: <528042.rc3408618909@nixpkgs.nixlore.dev>
References: <528042@nixpkgs.nixlore.dev> <528042.rc3408618909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528042#discussion_r3408674743
X-GitHub-Login: schembriaiden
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

Done
