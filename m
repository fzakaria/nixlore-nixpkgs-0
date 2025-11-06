From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 06 Nov 2025 01:15:15 +0000
Message-ID: <452306.rc2496696955@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2496547212@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2496547212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2496696955
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -568,10 +568,15 @@ stdenvNoCC.mkDerivation {
>    ''
>  
>    + optionalString cc.langFortran or false ''
> +      if [ -e $ccPath/${targetPrefix}gfortran ]; then

Fixed.
