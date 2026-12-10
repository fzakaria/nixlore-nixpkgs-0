From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deadalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:33 +0000
Message-ID: <600199.rc4874926536@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874926536
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153833.rGi7c2KYUfDstDn2q7V17FgTlPizA5C2HET52sN8I0E@z>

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
