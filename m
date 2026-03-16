From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 16 Mar 2026 03:51:41 +0000
Message-ID: <478011.rc2938005373@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.fb334bd4638c@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.fb334bd4638c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2938005373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-money/default.nix b/pkgs/development/python-modules/django-money/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "django-money";
> +    repo = "django-money";
> +    tag = version;
> +    hash = "sha256-JqAZaiJ2zCb7Jwvumqi16IrQ6clmcw71WpPzbhE2Fms=";
> +  };
> +
> +  disabled = pythonOlder "3.7";

```suggestion
```
