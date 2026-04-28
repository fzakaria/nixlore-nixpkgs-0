From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.ioncube-loader: 14.4.1 -> 15.5.0
Date: Tue, 28 Apr 2026 18:05:39 +0000
Message-ID: <514411.rc3156245841@nixpkgs.nixlore.dev>
In-Reply-To: <514411.patch.4e61398e4ddb@nixpkgs.nixlore.dev>
References: <514411@nixpkgs.nixlore.dev> <514411.patch.4e61398e4ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514411#discussion_r3156245841
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ioncube-loader/default.nix b/pkgs/development/php-packages/ioncube-loader/default.nix
> @@ -44,12 +48,10 @@ stdenv.mkDerivation {
>  
>    meta = {
>      description = "Use ionCube-encoded files on a web server";
> -    changelog = "https://www.ioncube.com/loaders.php";

This package is specifically for loader and the page you refer to is for encoder.

Also, page https://www.ioncube.com/loaders.php has the recent changelog

https://github.com/user-attachments/assets/cc3d872b-3a59-4447-8f89-35ac5bdaabc5

Unless there is another good reason to remove it I would prefer keeping it as is.
