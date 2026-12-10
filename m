From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.deadalus: init at 3.0.5
Date: Thu, 10 Dec 2026 15:38:00 +0000
Message-ID: <600199.rc4874918176@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.8fbcc1f02064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4874918176
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210153800.bgKrTNpaoU32B23LT0VTJhfFnzOdco0idq62T9-Uumo@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  ];
> +  nativeCheckInputs = [
> +    pytest
> +    pytest-benchmark
> +    pytest-cov
> +    pytest-xdist
> +  ];
> +  checkPhase = ''

```suggestion
  ];
  
  checkPhase = ''
```
