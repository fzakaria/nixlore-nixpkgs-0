From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ha-linky, nixos/ha-linky: init at 1.8.0
Date: Sun, 30 Aug 2026 01:57:41 +0000
Message-ID: <535785.rc3888213275@nixpkgs.nixlore.dev>
In-Reply-To: <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
References: <535785@nixpkgs.nixlore.dev> <535785.patch.9991adce2077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535785#discussion_r3888213275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/ha-linky/package.nix b/pkgs/by-name/ha/ha-linky/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/node_modules/ha-linky
> +    mkdir $out/bin
> +    mv * $out/lib/node_modules/ha-linky/

We should be explicit here to not copy some temporary files by accident.
