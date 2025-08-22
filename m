From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.8.5 -> 2.8.11, add completion, adopt
Date: Fri, 22 Aug 2025 19:21:35 +0000
Message-ID: <435943.rc2294492026@nixpkgs.nixlore.dev>
In-Reply-To: <435943.patch.bd8420d9c5ab@nixpkgs.nixlore.dev>
References: <435943@nixpkgs.nixlore.dev> <435943.patch.bd8420d9c5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435943#discussion_r2294492026
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
> @@ -46,13 +50,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
>      description = "Dependency Manager for PHP, shipped from the PHAR file";
>      homepage = "https://getcomposer.org/";
>      license = lib.licenses.mit;
>      mainProgram = "composer";
> -    maintainers = with lib.maintainers; [ ];
> +    maintainers = with lib.maintainers; [ patka ];
>      platforms = lib.platforms.all;

I think this is something where adding teams.php would actually make sense.
