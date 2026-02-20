From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtklib-ex: add wrapGAppsHook3
Date: Fri, 20 Feb 2026 00:13:21 +0000
Message-ID: <484819.rc2830754678@nixpkgs.nixlore.dev>
In-Reply-To: <484819.patch.d40f3442ae8c@nixpkgs.nixlore.dev>
References: <484819@nixpkgs.nixlore.dev> <484819.patch.d40f3442ae8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484819#discussion_r2830754678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-ex/package.nix b/pkgs/by-name/rt/rtklib-ex/package.nix
> @@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
>      lapack
>      qt6.wrapQtAppsHook
>      qt6.qttools
> +    wrapGAppsHook3

Please avoid double wrapping by disabling one wrapper and adding the arguments to another.
