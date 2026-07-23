From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 18:45:02 +0000
Message-ID: <544859.rc3640552875@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639824176@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639824176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640552875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -109,18 +100,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
>    ];
>  
>    pythonRelaxDeps = [
> -    "bleach"
> -    "celery"
> +    # nixpkgs ships newer versions than upstream's compatible-release pins allow

I am creating PRs for those deps, so that we can keep the rebuild count here low.

https://github.com/NixOS/nixpkgs/pull/544959

https://github.com/NixOS/nixpkgs/pull/442304
