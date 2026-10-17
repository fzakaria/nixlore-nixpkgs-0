From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pretix: fixup django-oauth-toolkit dependency
Date: Sat, 17 Oct 2026 12:00:10 +0000
Message-ID: <575217.rc4302583509@nixpkgs.nixlore.dev>
In-Reply-To: <575217.patch.51be77d0c4dc@nixpkgs.nixlore.dev>
References: <575217@nixpkgs.nixlore.dev> <575217.patch.51be77d0c4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575217#discussion_r4302583509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
> @@ -20,21 +20,8 @@ let
>        chardet = super.chardet_5;
>        django = super.django_5;
>        djangorestframework = super.djangorestframework_3_17;
> +      django-oauth-toolkit = super.django-oauth-toolkit_2;

The liner wants one less line here
