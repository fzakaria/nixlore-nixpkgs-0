From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Sun, 06 Sep 2026 18:35:46 +0000
Message-ID: <560590.rc3944889078@nixpkgs.nixlore.dev>
In-Reply-To: <560590.rc3944813463@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.rc3944813463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3944889078
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaml-cpp/package.nix b/pkgs/by-name/ya/yaml-cpp/package.nix
> @@ -48,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
>  
> -  passthru.updateScript = gitUpdater { };
> +  passthru.updateScript = gitUpdater { rev-prefix = "yaml-cpp-"; };

Thanks !
