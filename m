From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sat, 03 Jan 2026 02:31:23 +0000
Message-ID: <475728.rc2658658951@nixpkgs.nixlore.dev>
In-Reply-To: <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.patch.170a204e34cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2658658951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +
> +    # libptrscan
> +    mkdir -p libpince/libptrscan
> +    cp -r --no-preserve=mode,ownership ${libptrscanSource}   libpince/libptrscan
> +    cp -r --no-preserve=mode,ownership ${libptrscanBinary}/* libpince/libptrscan
> +
> +    # Translations
> +    ${qt6.qttools}/bin/lrelease i18n/ts/*

```suggestion
    lrelease i18n/ts/*
```
