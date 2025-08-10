From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] throne: init at 1.0.8-unstable-2025-10-29 (renamed from nekoray); nixos/throne: rename from nekoray
Date: Sun, 10 Aug 2025 06:08:04 +0000
Message-ID: <430949.rc2265130079@nixpkgs.nixlore.dev>
In-Reply-To: <430949.patch.7b88c51f9d11@nixpkgs.nixlore.dev>
References: <430949@nixpkgs.nixlore.dev> <430949.patch.7b88c51f9d11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430949#discussion_r2265130079
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
> @@ -132,14 +137,14 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>    };
>  
> -  # this tricks nix-update into also updating the vendorHash of nekobox-core
> -  passthru.goModules = finalAttrs.passthru.nekobox-core.goModules;
> +  # this tricks nix-update into also updating the vendorHash of thone-core

```suggestion
  # this tricks nix-update into also updating the vendorHash of throne-core
```
