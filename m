From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Wed, 24 Sep 2025 14:05:06 +0000
Message-ID: <428742.rc2375925237@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc2374739988@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc2374739988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2375925237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,107 +1,200 @@
> [...]
> -  rcversion = "1";
> +  # pinned upstream
> +  electron = electron_36;
>  in
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +
> +# This super fun yarn concoction was inspired by Toma's logseq package and
> +# partly my own figma-linux package

We copy code from the same repo from another place and it is really not complicated code. The comment will just get out of date over time and have no value explaining things.
