From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 02:32:36 +0000
Message-ID: <453792.rc2463163676@nixpkgs.nixlore.dev>
In-Reply-To: <453792.patch.b77e8364f49d@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.patch.b77e8364f49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2463163676
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedupe/default.nix b/pkgs/development/python-modules/dedupe/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      substituteInPlace pyproject.toml \
> +        --replace-fail 'addopts = "--cov dedupe --cov-report xml"' 'addopts = ""'
> +    '';
> +
> +    build-system = [
> +      cython
> +      setuptools
> +      wheel

```suggestion
```
