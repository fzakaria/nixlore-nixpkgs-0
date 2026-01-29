From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imagemagick: fix cross compile
Date: Thu, 29 Jan 2026 18:30:41 +0000
Message-ID: <474586.rc2742974580@nixpkgs.nixlore.dev>
In-Reply-To: <474586.rc2741358226@nixpkgs.nixlore.dev>
References: <474586@nixpkgs.nixlore.dev> <474586.rc2741358226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474586#discussion_r2742974580
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/imagick/default.nix b/pkgs/development/php-packages/imagick/default.nix
> @@ -1,27 +1,29 @@
> [...]
> +  depsBuildBuild = [ pkg-config ];
> +
>    nativeBuildInputs = [ pkg-config ];
> +
>    buildInputs = [ pcre2 ];
>  
> -  meta = {
> +  meta = with lib; {

ups i forgot
