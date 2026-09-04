From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: 2.5.0-dev3 -> 2.6.0-unstable-2026-08-18
Date: Fri, 04 Sep 2026 20:11:52 +0000
Message-ID: <555754.rc3937583865@nixpkgs.nixlore.dev>
In-Reply-To: <555754.patch.e096e18aa687@nixpkgs.nixlore.dev>
References: <555754@nixpkgs.nixlore.dev> <555754.patch.e096e18aa687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555754#discussion_r3937583865
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
> @@ -35,20 +37,25 @@ let
> [...]
>  
>    nativeBuildInputs = [
>      cmake
>      doxygen
>      graphviz
> -    libsForQt5.wrapQtAppsHook
> +    python
> +    wrapGAppsHook3

Don't we need to disable gapps wrapping to avoid double wrapping?
