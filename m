From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownify: init at 0.9.6
Date: Wed, 18 Mar 2026 15:59:19 +0000
Message-ID: <501021.rc2954515642@nixpkgs.nixlore.dev>
In-Reply-To: <501021.patch.5449d87d51cd@nixpkgs.nixlore.dev>
References: <501021@nixpkgs.nixlore.dev> <501021.patch.5449d87d51cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501021#discussion_r2954515642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownify/default.nix b/pkgs/development/python-modules/django-markdownify/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    django
> +    markdown
> +    bleach
> +  ];

```suggestion
  ]
  ++ bleach.optional-dependencies.css;
```
https://github.com/erwinmatijsen/django-markdownify/blob/0.9.6/setup.py#L34
