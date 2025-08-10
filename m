From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: 299.250725.1 -> 301.250806.1
Date: Sun, 10 Aug 2025 16:06:13 +0000
Message-ID: <432506.rc2265344782@nixpkgs.nixlore.dev>
In-Reply-To: <432506.patch.df955a9eeffa@nixpkgs.nixlore.dev>
References: <432506@nixpkgs.nixlore.dev> <432506.patch.df955a9eeffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432506#discussion_r2265344782
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
> @@ -34,13 +34,13 @@ appimageTools.wrapType2 rec {
>      allowedVersions = ".+\\.[0-9]{6}\\..+";
>    };
>  
> -  meta = {
> +  meta = with lib; {

`with lib` is specifically getting removed from everywhere, why adding it back?
