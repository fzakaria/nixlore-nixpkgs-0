From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:41:55 +0000
Message-ID: <430180.rc2249268906@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249268906
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/excalifont/package.nix b/pkgs/by-name/ex/excalifont/package.nix
> @@ -41,7 +41,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    meta = {
>      homepage = "https://plus.excalidraw.com/excalifont";
> -    description = "Excalifont is based on the original handwritten Virgil font carefully curated to improve legibility while preserving its hand-drawn nature";
> +    description = "Based on the original handwritten Virgil font carefully curated to improve legibility while preserving its hand-drawn nature";

The original one isn't correct but this is worse
