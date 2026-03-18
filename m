From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-markdownify: init at 0.9.6
Date: Wed, 18 Mar 2026 15:59:28 +0000
Message-ID: <501021.rc2954517030@nixpkgs.nixlore.dev>
In-Reply-To: <501021.patch.5449d87d51cd@nixpkgs.nixlore.dev>
References: <501021@nixpkgs.nixlore.dev> <501021.patch.5449d87d51cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501021#discussion_r2954517030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-markdownify/default.nix b/pkgs/development/python-modules/django-markdownify/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    # Test settings didn't setup DjangoTemplates
> +    "test_markdownify_nodelist"
> +  ];
> +
> +  meta = {
> +    description = "Markdown template filter for Django";
> +    homepage = "https://github.com/erwinmatijsen/django-markdownify";
> +    changelog = "https://github.com/erwinmatijsen/django-markdownify/blob/${finalAttrs.src.tag}/CHANGELOG.md";

404
