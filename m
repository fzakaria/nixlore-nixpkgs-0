From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Tue, 03 Mar 2026 07:53:50 +0000
Message-ID: <495715.rc2876713741@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc2871306860@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc2871306860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2876713741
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

I'm fine with that but I don't think "Aporetic fonts" is a good description because it doesn't say anything more than the package name.
