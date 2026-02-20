From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtklib-ex: add wrapGAppsHook3
Date: Fri, 20 Feb 2026 11:07:25 +0000
Message-ID: <484819.rc2832671146@nixpkgs.nixlore.dev>
In-Reply-To: <484819.rc2830754678@nixpkgs.nixlore.dev>
References: <484819@nixpkgs.nixlore.dev> <484819.rc2830754678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484819#discussion_r2832671146
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-ex/package.nix b/pkgs/by-name/rt/rtklib-ex/package.nix
> @@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
>      lapack
>      qt6.wrapQtAppsHook
>      qt6.qttools
> +    wrapGAppsHook3

I don't know how to do that. Do you have an example of another package that does this?
