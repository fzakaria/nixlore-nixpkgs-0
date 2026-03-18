From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-dbbackup: init at 5.2.0
Date: Wed, 18 Mar 2026 15:46:02 +0000
Message-ID: <500634.rc2954426104@nixpkgs.nixlore.dev>
In-Reply-To: <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
References: <500634@nixpkgs.nixlore.dev> <500634.patch.93f0956ac297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500634#discussion_r2954426104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  pytz,
> +  setuptools,
> +  testfixtures,
> +  writableTmpDirAsHomeHook,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "django-dbbackup";
> +  version = "4.3.0";

```suggestion
  version = "5.2.0";
```
