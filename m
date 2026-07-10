From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adslib: 0-unstable-2026-04-27 -> 113.0.34-1
Date: Fri, 10 Jul 2026 09:48:21 +0000
Message-ID: <535858.rc3557953115@nixpkgs.nixlore.dev>
In-Reply-To: <535858.patch.702057b5bfed@nixpkgs.nixlore.dev>
References: <535858@nixpkgs.nixlore.dev> <535858.patch.702057b5bfed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535858#discussion_r3557953115
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adslib/package.nix b/pkgs/by-name/ad/adslib/package.nix
> @@ -27,11 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # `adslib.so` rather than the meson default `libadslib.so`.
> -    ln -s libadslib.so $out/lib/adslib.so
> +    # `adslib.so` rather than the meson default `libAdsLib.so`.
> +    ln -s libAdsLib.so $out/lib/adslib.so
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = gitUpdater { };

You can simply drop this line altogether, see:

- https://github.com/NixOS/nixpkgs/pull/502056
