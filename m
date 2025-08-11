From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: 1.6.9 -> 1.6.10
Date: Mon, 11 Aug 2025 22:37:04 +0000
Message-ID: <432694.rc2268159572@nixpkgs.nixlore.dev>
In-Reply-To: <432694.rc2268109551@nixpkgs.nixlore.dev>
References: <432694@nixpkgs.nixlore.dev> <432694.rc2268109551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432694#discussion_r2268159572
X-GitHub-Login: ghost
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

sorry i can't
