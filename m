From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipeline: fix playback errors; overhaul build
Date: Sat, 03 Jan 2026 11:42:29 +0000
Message-ID: <470280.rc2658879020@nixpkgs.nixlore.dev>
In-Reply-To: <470280.rc2658826698@nixpkgs.nixlore.dev>
References: <470280@nixpkgs.nixlore.dev> <470280.rc2658826698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470280#discussion_r2658879020
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
> @@ -35,25 +37,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    tag = finalAttrs.version;
>      hash = "sha256-iMBdyjN6fMDOSE110tA9i6+D4UaNGG2aBoq+4s0YyJI=";
>    };
>  
>    cargoDeps = rustPlatform.fetchCargoVendor {
> -    inherit (finalAttrs) src;
> +    inherit (finalAttrs) src pname version;
>      hash = "sha256-w+q90i6FQRPFceniUfwouU2p673O4sVnsRfowCu2fWY=";

Looks like codeberg is temporarily down and I cannot verify this. Let's trust ofborg then.
