From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Mon, 31 Aug 2026 09:11:25 +0000
Message-ID: <557740.rc3893110637@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.72402b97d81b@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.72402b97d81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3893110637
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -68,10 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://github.com/bragefuglseth/keypunch/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.gpl3Plus;
>      mainProgram = "keypunch";
> -    maintainers = with lib.maintainers; [
> -      tomasajt
> -      getchoo
> -    ];
> +    maintainers = with lib.maintainers; [ tomasajt ];

Removing a maintainer shall not be considered a cleanup! Did you discuss this with @getchoo? Also, I'd advise to keep the 1 line per maintainer, especially if this list should be edited in the future.
