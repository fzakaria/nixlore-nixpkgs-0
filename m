From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Wed, 20 May 2026 17:32:30 +0000
Message-ID: <521960.rc3275888843@nixpkgs.nixlore.dev>
In-Reply-To: <521960.rc3275755896@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev> <521960.rc3275755896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#discussion_r3275888843
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
> @@ -82,7 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl2Plus;
>      maintainers = with lib.maintainers; [
>        diogotcorreia
> +      philocalyst
>      ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

Added windows too! Thanks for checking.
