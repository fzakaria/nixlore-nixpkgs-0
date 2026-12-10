From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deadalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:51 +0000
Message-ID: <600199.rc4874930887@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874930887
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153851.4lH463EqTtWEILGuaK_phutl8QFo0MIxg2sBva8t7jg@z>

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
