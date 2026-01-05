From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfie: fix license
Date: Mon, 05 Jan 2026 15:26:02 +0000
Message-ID: <477179.rc2661882302@nixpkgs.nixlore.dev>
In-Reply-To: <477179.rc2661862212@nixpkgs.nixlore.dev>
References: <477179@nixpkgs.nixlore.dev> <477179.rc2661862212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477179#discussion_r2661882302
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfie/package.nix b/pkgs/by-name/gf/gfie/package.nix
> @@ -40,12 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    description = "Powerful proprietary image editor, especially suitable for creating icons, cursors, animations and icon libraries";
>      homepage = "https://greenfishsoftware.org/gfie.php";
> -    license = with lib.licenses; [ gpl3 ];
> +    license = with lib.licenses; [ unfreeRedistributable ];
>      maintainers = with lib.maintainers; [ pluiedev ];
>      platforms = [ "x86_64-linux" ];
>      mainProgram = "gfie";
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

YES
