From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.clearpasspy: init at 1.1.3
Date: Thu, 28 Aug 2025 20:03:06 +0000
Message-ID: <436365.rc2308412718@nixpkgs.nixlore.dev>
In-Reply-To: <436365.patch.dc5be8dcdbd1@nixpkgs.nixlore.dev>
References: <436365@nixpkgs.nixlore.dev> <436365.patch.dc5be8dcdbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436365#discussion_r2308412718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clearpasspy/default.nix b/pkgs/development/python-modules/clearpasspy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [
> +    pythonRelaxDepsHook
> +  ];
> +

```suggestion
```

Automatically added when `pythonRelaxDeps` is set.
