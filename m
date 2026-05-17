From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kavita: 0.8.8.3 -> 0.9.0.2
Date: Sun, 17 May 2026 20:28:06 +0000
Message-ID: <515309.rc3255432494@nixpkgs.nixlore.dev>
In-Reply-To: <515309.patch.08dc6a8739ca@nixpkgs.nixlore.dev>
References: <515309@nixpkgs.nixlore.dev> <515309.patch.08dc6a8739ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515309#discussion_r3255432494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kavita/package.nix b/pkgs/by-name/ka/kavita/package.nix
> @@ -31,18 +31,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>  
> -      substituteInPlace API/Startup.cs API/Services/LocalizationService.cs API/Controllers/FallbackController.cs \
> +      substituteInPlace Kavita.Server/Startup.cs Kavita.Services/LocalizationService.cs Kavita.Server/Controllers/FallbackController.cs \
>          --subst-var-by webroot "${finalAttrs.frontend}/lib/node_modules/kavita-webui/dist/browser"
>      '';
>  
> -    executables = [ "API" ];
> +    #executables = [ "Kavita.Server/API" ];

If this is no longer required, we should remove the code.
