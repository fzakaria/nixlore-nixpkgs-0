From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yanic: 1.8.3 -> 1.9.0
Date: Fri, 28 Aug 2026 09:52:22 +0000
Message-ID: <556515.rc3879655004@nixpkgs.nixlore.dev>
In-Reply-To: <556515.patch.ce975198fb05@nixpkgs.nixlore.dev>
References: <556515@nixpkgs.nixlore.dev> <556515.patch.ce975198fb05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556515#discussion_r3879655004
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yanic/package.nix b/pkgs/by-name/ya/yanic/package.nix
> @@ -37,7 +40,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Tool to collect and aggregate respondd data";
>      homepage = "https://github.com/FreifunkBremen/yanic";
> -    changelog = "https://github.com/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.rev}";
> +    changelog = "https://github.com/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.tag}";

Please also update the homepage and changelog here

https://codeberg.org/FreifunkBremen/yanic/ or https://freifunkbremen.codeberg.page/yanic/ (not sure which one is better, i'm usually looking for the git repo, but that's not the homepage)

https://codeberg.org/FreifunkBremen/yanic/releases/tag/${finalAttrs.src.tag}
