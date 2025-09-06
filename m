From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phpPackages.phan: migrate to buildComposerProject2 and add versionCheckHook; 5.5.1 -> 6.0.0
Date: Sat, 06 Sep 2025 08:27:56 +0000
Message-ID: <440374.rc2326652196@nixpkgs.nixlore.dev>
In-Reply-To: <440374.patch.81c11051dcf1@nixpkgs.nixlore.dev>
References: <440374@nixpkgs.nixlore.dev> <440374.patch.81c11051dcf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440374#discussion_r2326652196
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
> @@ -2,9 +2,10 @@
>    lib,
>    fetchFromGitHub,
>    php,
> +  versionCheckHook,
>  }:
>  
> -(php.withExtensions ({ enabled, all }: enabled ++ (with all; [ ast ]))).buildComposerProject
> +(php.withExtensions ({ enabled, all }: enabled ++ (with all; [ ast ]))).buildComposerProject2

Do we need this package to be in phpPackages?
