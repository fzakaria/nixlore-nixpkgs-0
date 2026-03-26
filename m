From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qogir-icon-theme: 2025-02-15 -> 0-unstable-2025-11-04
Date: Thu, 26 Mar 2026 21:43:12 +0000
Message-ID: <501634.rc2997822440@nixpkgs.nixlore.dev>
In-Reply-To: <501634.patch.c9bf23154c05@nixpkgs.nixlore.dev>
References: <501634@nixpkgs.nixlore.dev> <501634.patch.c9bf23154c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501634#discussion_r2997822440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qo/qogir-icon-theme/package.nix b/pkgs/by-name/qo/qogir-icon-theme/package.nix
> @@ -45,6 +45,10 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "dark" "all" ] color
>      dontPatchELF = true;
>      dontRewriteSymlinks = true;
>  
> +    patches = [
> +      ./2026-03-20-missing-icons.patch
> +    ];

Just using ln would probably be simpler here.
