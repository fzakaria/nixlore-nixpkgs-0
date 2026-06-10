From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Wed, 10 Jun 2026 01:11:07 +0000
Message-ID: <501051.rc3384822215@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.4721e7ea1b5f@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.4721e7ea1b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3384822215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-select2/default.nix b/pkgs/development/python-modules/django-select2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    django
> +    django-appconf
> +  ];
> +
> +  meta = {
> +    description = "Custom autocomplete fields for Django";
> +    homepage = "https://github.com/codingjoe/django-select2";
> +    changelog = "https://github.com/codingjoe/django-select2/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/codingjoe/django-select2/releases/tag/${finalAttrs.src.tag}";
```
