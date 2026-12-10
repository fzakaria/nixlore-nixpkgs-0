From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:33 +0000
Message-ID: <600199.rc4874926536@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.f4727d7ddfbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874926536
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153833._9wOba27bjQyLJO1H4khWhdHej0r9sqsMjmrDY2v6Ts@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    numexpr
> +    numpy
> +    scipy
> +    xarray
> +  ];
> +
> +  doCheck = true;
> +  pythonRemoveDeps = [

```suggestion
  doCheck = true;
  
  pythonRemoveDeps = [
```
