From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: fix runtime errors
Date: Sat, 20 Dec 2025 10:28:28 +0000
Message-ID: <472543.rc2637029186@nixpkgs.nixlore.dev>
In-Reply-To: <472543.rc2637024610@nixpkgs.nixlore.dev>
References: <472543@nixpkgs.nixlore.dev> <472543.rc2637024610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472543#discussion_r2637029186
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
> @@ -151,6 +151,12 @@ stdenv.mkDerivation (finalAttrs: {
>      mesa
>    ];
>  
> +  hardeningDisable = [
> +    # Do not remove without testing properly,
> +    # without it produces errors during runtime

Done, thank you.
