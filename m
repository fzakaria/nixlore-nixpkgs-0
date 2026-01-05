From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfie: fix license
Date: Mon, 05 Jan 2026 15:26:54 +0000
Message-ID: <477179.rc2661885467@nixpkgs.nixlore.dev>
In-Reply-To: <477179.rc2661861923@nixpkgs.nixlore.dev>
References: <477179@nixpkgs.nixlore.dev> <477179.rc2661861923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477179#discussion_r2661885467
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
> @@ -40,12 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> -    description = "Powerful open source image editor, especially suitable for creating icons, cursors, animations and icon libraries";
> +    description = "Powerful proprietary image editor, especially suitable for creating icons, cursors, animations and icon libraries";
>      homepage = "https://greenfishsoftware.org/gfie.php";
> -    license = with lib.licenses; [ gpl3 ];
> +    license = with lib.licenses; [ unfreeRedistributable ];

Okay. Although I guess it should be `unfree` because we cannot distribute our derivation in this manner, but we need to.

> You agree not to modify, adapt, rent, lease, loan, sell, or create derivative works based on the Software or any part thereof.
