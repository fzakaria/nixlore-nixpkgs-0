From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 16 Mar 2026 04:06:02 +0000
Message-ID: <478011.rc2938032736@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.c6a8e4e887db@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.c6a8e4e887db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2938032736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4374,10 +4380,19 @@ self: super: with self; {
> [...]
>    django-sql-utils = callPackage ../development/python-modules/django-sql-utils { };
>  
> +  django-sslserver = callPackage ../development/python-modules/django-sslserver { };
> +
>    django-statici18n = callPackage ../development/python-modules/django-statici18n { };
>  
> +  django-stdimage = callPackage ../development/python-modules/django-stdimage {
> +    django = django_4;

This is not allowed in python3Packages!
