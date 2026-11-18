From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiddl: init at 3.4.4
Date: Wed, 18 Nov 2026 09:58:57 +0000
Message-ID: <574197.rc4612042573@nixpkgs.nixlore.dev>
In-Reply-To: <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
References: <574197@nixpkgs.nixlore.dev> <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574197#discussion_r4612042573
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pyproject = true;
> +  pythonImportsCheck = "tiddl";
> +  build-system = [ python3Packages.uv ];
> +  nativeBuildInputs = with python3Packages; [
> +    setuptools
> +    uv
> +  ];

```suggestion
```

This is not needed when `build-system` has `setuptools`.
