From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Mon, 31 Aug 2026 10:57:54 +0000
Message-ID: <557740.rc3893825567@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3893110637@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3893110637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3893825567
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

Once again, your usage of the word 'cleanup' is misleading - just explain what is the change in the commit message - don't use such a general and broad title. As I requested in my previous comment, please keep the 1 line per maintainer.
