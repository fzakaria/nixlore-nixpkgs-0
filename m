From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Mon, 02 Mar 2026 09:14:42 +0000
Message-ID: <495715.rc2871306860@nixpkgs.nixlore.dev>
In-Reply-To: <495715.r3874927162@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.r3874927162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2871306860
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aporetic-bin/package.nix b/pkgs/by-name/ap/aporetic-bin/package.nix
> @@ -18,15 +19,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      homepage = "https://github.com/protesilaos/aporetic";
> -    description = ''
> -      Custom build of Iosevka with different style and metrics than the default. This is the successor to my "Iosevka Comfy" fonts.
> +    description = "Aporetic fonts";

Why did we change the description? Was it too long? The new description doesn't say anything more than the package name. What about:

> Customised build of the Iosevka typeface with a consistent rounded style and overrides for almost all individual glyphs
