From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Mon, 29 Sep 2025 15:56:54 +0000
Message-ID: <445935.rc2388486747@nixpkgs.nixlore.dev>
In-Reply-To: <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.patch.a60f412cc6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2388486747
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-idlMW8DcWWcYUVYDexAKGp3ByXn8hJ7+mfkItTkD/44=";
> +
> +  cargoBuildFlags = [
> +    "--bin=gdscript-formatter"
> +  ];
> +

You could also add an update script, so we get [automatic package updates](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates):


```suggestion

  passthru.updateScript = nix-update-script { };
  
```
