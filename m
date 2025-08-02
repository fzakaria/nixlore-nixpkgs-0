From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:40:11 +0000
Message-ID: <430180.rc2249268404@nixpkgs.nixlore.dev>
In-Reply-To: <430180@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249268404
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crc32c/package.nix b/pkgs/by-name/cr/crc32c/package.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/google/crc32c";
> -    description = "CRC32C implementation with support for CPU-specific acceleration instructions";
> +    description = "Implementation with support for CPU-specific acceleration instructions";

It's repeating but it's necessary.
