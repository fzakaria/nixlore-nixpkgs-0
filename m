From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkcd-font: use installFonts hook
Date: Sun, 05 Apr 2026 20:58:06 +0000
Message-ID: <505701.rc3037347955@nixpkgs.nixlore.dev>
In-Reply-To: <505701.patch.75ed07429729@nixpkgs.nixlore.dev>
References: <505701@nixpkgs.nixlore.dev> <505701.patch.75ed07429729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505701#discussion_r3037347955
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkcd-font/package.nix b/pkgs/by-name/xk/xkcd-font/package.nix
> @@ -15,20 +16,20 @@ stdenvNoCC.mkDerivation {
>      hash = "sha256-1DgSx2L+OpXuPVSXbbl/hcZUyBK9ikPyGWuk6wNzlwc=";
>    };
>  
> -  installPhase = ''
> -    runHook preInstall
> +  preInstall = "rm xkcd/build/xkcd.otf";

Why this ?
