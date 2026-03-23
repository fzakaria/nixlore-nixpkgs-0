From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.indevolt-api: init at 1.2.2
Date: Mon, 23 Mar 2026 00:50:54 +0000
Message-ID: <502330.rc2972379578@nixpkgs.nixlore.dev>
In-Reply-To: <502330.patch.7505e6cd4a49@nixpkgs.nixlore.dev>
References: <502330@nixpkgs.nixlore.dev> <502330.patch.7505e6cd4a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502330#discussion_r2972379578
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indevolt-api/default.nix b/pkgs/development/python-modules/indevolt-api/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-IDX7GgEDLryKTVIQM52hApI5Il+V7ay9usmL5FPc6vc=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];

```suggestion
  build-system = [ setuptools ];
```

setuptools **+ wheel** is some  cargo culting relict from the setuptools docs from years ago. it is almost never required like that.
