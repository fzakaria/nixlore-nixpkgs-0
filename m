From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taradino{,-shareware}: init at 20251031
Date: Mon, 01 Dec 2025 13:59:50 +0000
Message-ID: <436275.rc2577207423@nixpkgs.nixlore.dev>
In-Reply-To: <436275.patch.2745bd07633e@nixpkgs.nixlore.dev>
References: <436275@nixpkgs.nixlore.dev> <436275.patch.2745bd07633e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436275#discussion_r2577207423
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ]
> +  ++ lib.optional withSharewareData unzip;

```suggestion
  ++ lib.optionals withSharewareData [
    unzip
  ];
```
