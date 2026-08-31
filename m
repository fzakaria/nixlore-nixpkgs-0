From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-classy-tags: format to pyproject
Date: Mon, 31 Aug 2026 19:07:39 +0000
Message-ID: <550989.rc3897523396@nixpkgs.nixlore.dev>
In-Reply-To: <550989.patch.0a2f5eda179a@nixpkgs.nixlore.dev>
References: <550989@nixpkgs.nixlore.dev> <550989.patch.0a2f5eda179a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550989#discussion_r3897523396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-classy-tags/default.nix b/pkgs/development/python-modules/django-classy-tags/default.nix
> @@ -1,30 +1,41 @@
> [...]
> +    pytest-django
> +  ];
>  
>    pythonImportsCheck = [ "classytags" ];
>  
>    meta = {
>      description = "Class based template tags for Django";
> -    homepage = "https://github.com/divio/django-classy-tags";

Please keep this as downloadPage
