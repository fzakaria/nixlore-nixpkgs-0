From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.universal-pidff: add broken build targets
Date: Wed, 11 Feb 2026 17:22:28 +0000
Message-ID: <488572.rc2794532775@nixpkgs.nixlore.dev>
In-Reply-To: <488572.patch.561dbd321cbe@nixpkgs.nixlore.dev>
References: <488572@nixpkgs.nixlore.dev> <488572.patch.561dbd321cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488572#discussion_r2794532775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/universal-pidff/default.nix b/pkgs/os-specific/linux/universal-pidff/default.nix
> @@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
>      ];
>      platforms = lib.platforms.linux;
> 
> -    # Broken due to missing linux/minmax.h
> -    broken = kernel.kernelOlder "5.10";
> +    # Broken < 5.10 due to missing linux/minmax.h

```suggestion
```
