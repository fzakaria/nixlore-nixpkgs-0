From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: 2.5.0-dev3 -> 2.6.0-unstable-2026-08-18
Date: Mon, 07 Sep 2026 19:41:43 +0000
Message-ID: <555754.rc3952268146@nixpkgs.nixlore.dev>
In-Reply-To: <555754.rc3937583865@nixpkgs.nixlore.dev>
References: <555754@nixpkgs.nixlore.dev> <555754.rc3937583865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555754#discussion_r3952268146
X-GitHub-Login: onny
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

thank you, fixed!
