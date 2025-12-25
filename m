From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 25.11] linkwarden: 2.13.1 -> 2.13.3
Date: Thu, 25 Dec 2025 20:22:50 +0000
Message-ID: <474184.rc2647250406@nixpkgs.nixlore.dev>
In-Reply-To: <474184.rc2647247217@nixpkgs.nixlore.dev>
References: <474184@nixpkgs.nixlore.dev> <474184.rc2647247217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474184#discussion_r2647250406
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
> @@ -73,23 +71,27 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +    inherit (finalAttrs) src missingHashes;
> +    hash = "sha256-TCjTG3nbS7uTJA9eVe0imR6+s73yu2FU8Vk3nwRKd4c=";
>    };
>  
>    nativeBuildInputs = [
>      makeBinaryWrapper
>      nodejs
> -    prisma

No idea how that happenend, but I fixed it now
