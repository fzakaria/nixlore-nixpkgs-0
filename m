From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Mon, 16 Mar 2026 03:52:12 +0000
Message-ID: <478011.rc2938006400@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.d5192695eab3@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.d5192695eab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2938006400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-recurrence/default.nix b/pkgs/development/python-modules/django-recurrence/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  build-system = [ setuptools-scm ];
> +  doCheck = true;
> +  pythonImportsCheck = [ "recurrence" ];
> +  nativeCheckInputs = [
> +    pytest-django
> +    pytest-cov
> +    pytest-sugar

```suggestion
```
