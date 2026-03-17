From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-dbbackup: init at 5.2.0
Date: Tue, 17 Mar 2026 14:16:55 +0000
Message-ID: <500634.rc2947106446@nixpkgs.nixlore.dev>
In-Reply-To: <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
References: <500634@nixpkgs.nixlore.dev> <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500634#discussion_r2947106446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    testfixtures
> +    tox
> +  ];
> +
> +  meta = {
> +    description = "Management commands to help backup and restore your project database and media files";
> +    homepage = "https://github.com/Archmonger/django-dbbackup";
> +    changelog = "https://github.com/Archmonger/django-dbbackup/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/Archmonger/django-dbbackup/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
