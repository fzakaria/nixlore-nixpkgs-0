From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inventree: Init at 1.2.6
Date: Mon, 18 May 2026 06:08:38 +0000
Message-ID: <506315.rc3256685367@nixpkgs.nixlore.dev>
In-Reply-To: <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
References: <506315@nixpkgs.nixlore.dev> <506315.patch.f41372db10f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506315#discussion_r3256685367
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,308 @@
> [...]
> +  '';
> +
> +  nativeCheckInputs = with python3Packages; [
> +    django-test-migrations
> +    pytest-django
> +    pytest-env
> +    invoke
> +    coverage

```suggestion
```
We don't care about coverage.
