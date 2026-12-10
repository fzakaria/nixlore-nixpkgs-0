From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:19 +0000
Message-ID: <600199.rc4874922909@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874922909
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153819.jIz9KcqSgV24FbK7kwGH4XlucwmtS9fQv_NN7fE-QfQ@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  pythonRemoveDeps = [
> +    "py"
> +    "pytest"
> +    "pytest-benchmark"
> +    "pytest-cov"
> +    "pytest-xdist"
> +  ];
> +  nativeCheckInputs = [

```suggestion
  ];
  
  nativeCheckInputs = [
```
