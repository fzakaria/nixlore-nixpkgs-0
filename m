From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Tue, 17 Feb 2026 13:40:58 +0000
Message-ID: <479797.rc2817100605@nixpkgs.nixlore.dev>
In-Reply-To: <479797.rc2816898853@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev> <479797.rc2816898853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#discussion_r2817100605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
> @@ -1,9 +1,15 @@
>  {
> +  lib,
>    mkKdeDerivation,
>    qtwayland,
>    qtmultimedia,
>    opencv,
> +  tesseractLanguages ? [ ],

You probably mean TESSDATA_PREFIX https://tesseract-ocr.github.io/tessdoc/Command-Line-Usage.html#:~:text=the%20%E2%80%9Ctessdata%E2%80%9D%20directory.-,TESSDATA_PREFIX,-environment%20variable%20should
