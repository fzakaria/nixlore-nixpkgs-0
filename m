From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3: Init at 0.5.1
Date: Wed, 13 Aug 2025 19:37:11 +0000
Message-ID: <433369.rc2274433017@nixpkgs.nixlore.dev>
In-Reply-To: <433369.patch.4113c68e441c@nixpkgs.nixlore.dev>
References: <433369@nixpkgs.nixlore.dev> <433369.patch.4113c68e441c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433369#discussion_r2274433017
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arro3/default.nix b/pkgs/development/python-modules/arro3/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +        pname
> +        version
> +        src
> +        cargoDeps
> +        dependencies
> +        pythonImportsCheck
> +        ;
> +      format = "pyproject";

```suggestion
pyproject = true;
```
