From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.16.2 -> 5.17
Date: Fri, 17 Apr 2026 13:55:32 +0000
Message-ID: <510728.rc3100819222@nixpkgs.nixlore.dev>
In-Reply-To: <510728.patch.cd8f3c05dc59@nixpkgs.nixlore.dev>
References: <510728@nixpkgs.nixlore.dev> <510728.patch.cd8f3c05dc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510728#discussion_r3100819222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
> @@ -20,18 +21,54 @@
> [...]
> -    tag = "v${version}";
> -    hash = "sha256-pakOpch5r2ug0UDSqEU34qr4Tz1/mkuFiHW+IOUuGcc=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UGKMSXB+Hg865sAk5ePc/noO3eNTr7b3pp7tvNvn1T8=";
>    };
>  
> +  # https://github.com/celery/django-celery-beat/pull/1009
> +  patches = [

We could also fetch the entire merged PR but whatever.
