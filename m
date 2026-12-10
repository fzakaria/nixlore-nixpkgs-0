From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:51 +0000
Message-ID: <600199.rc4874930887@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874930887
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153851.KMFVh-LyhClbYH7yJEpgXbtMiqjB1sHAx3Z1UdON9B0@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  build-system = [
> +    cython
> +    mpi4py
> +    numpy
> +    setuptools
> +    wheel
> +  ];
> +  dependencies = [

```suggestion
  ];
  
  dependencies = [
```
