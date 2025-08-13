From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: 1.6.9 -> 1.6.10
Date: Wed, 13 Aug 2025 12:08:57 +0000
Message-ID: <432694.rc2273219186@nixpkgs.nixlore.dev>
In-Reply-To: <432694.rc2268109551@nixpkgs.nixlore.dev>
References: <432694@nixpkgs.nixlore.dev> <432694.rc2268109551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432694#discussion_r2273219186
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparkle/package.nix b/pkgs/by-name/sp/sparkle/package.nix
> @@ -31,61 +40,73 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    passthru.updateScript = ./update.sh;
>  
>    meta = {
>      description = "Another Mihomo GUI";
>      homepage = "https://github.com/xishang0128/sparkle";
> +    license = lib.licenses.gpl3Plus;
>      mainProgram = "sparkle";
> +    maintainers = with lib.maintainers; [ ];

I think @Sigmanificient is already in charge of this PR, so he is better placed than me to merge it. I would just like to know if we can guarantee maintenance of the packages you're updating in some way...
