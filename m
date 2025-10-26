From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 02:31:55 +0000
Message-ID: <453792.rc2463163534@nixpkgs.nixlore.dev>
In-Reply-To: <453792.patch.a21f05cdb18d@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.patch.a21f05cdb18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2463163534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dedupe-pylbfgs/default.nix b/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    hash = "sha256-H416dgZQxyqsnhmlK5keW8cJWY6gea4mebVuP0IEVOU=";
> +  };
> +
> +  postPatch = ''
> +    # Remove coverage flag from pytest configuration
> +    substituteInPlace setup.cfg \
> +      --replace-fail "addopts = --cov lbfgs" ""
> +  '';

```suggestion
Use `pytest-cov-stub`.
```
