From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Fri, 24 Jul 2026 00:33:51 +0000
Message-ID: <544859.rc3642210102@nixpkgs.nixlore.dev>
In-Reply-To: <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.patch.f696eba92a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3642210102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -109,19 +95,11 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
>      "django-allauth"
> -    "django-auditlog"
> -    "django-cachalot"
> -    "django-guardian"
>      "drf-spectacular-sidecar"
> -    "python-dotenv"
> -    "gotenberg-client"
> +    "nltk"

nltk can go when https://github.com/NixOS/nixpkgs/pull/545023 is merged
