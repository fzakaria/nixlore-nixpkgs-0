From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Wed, 08 Apr 2026 15:34:41 +0000
Message-ID: <503933.rc3052456097@nixpkgs.nixlore.dev>
In-Reply-To: <503933.rc3034006211@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.rc3034006211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3052456097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -58,9 +54,15 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +    # Look up librespot from PATH at runtime
> +    ./ariacast.patch
> +
>      # Look up librespot from PATH at runtime
>      ./librespot.patch
>  
> +    # https://github.com/music-assistant/server/pull/3485
> +    ./spotify-connect-no-pkce.diff

With the 2.8.2 release the patch is included, so we do not need to fetch it at all.
