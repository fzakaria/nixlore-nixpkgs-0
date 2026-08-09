From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] networkmanager: 1.56.0 -> 1.58.0
Date: Sun, 09 Aug 2026 21:43:21 +0000
Message-ID: <548280.rc3745382415@nixpkgs.nixlore.dev>
In-Reply-To: <548280.rc3700685119@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev> <548280.rc3700685119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280#discussion_r3745382415
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
> @@ -103,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Features
>      # Allow using iwd when configured to do so
> +    (lib.mesonBool "clat" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) # fails to find UAPI headers
>      "-Diwd=true"

Removed.
