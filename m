From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlottie: build with meson
Date: Tue, 07 Oct 2025 10:02:11 +0000
Message-ID: <448814.rc2410090994@nixpkgs.nixlore.dev>
In-Reply-To: <448814.patch.ab01c588b514@nixpkgs.nixlore.dev>
References: <448814@nixpkgs.nixlore.dev> <448814.patch.ab01c588b514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448814#discussion_r2410090994
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlottie/package.nix b/pkgs/by-name/rl/rlottie/package.nix
> @@ -3,40 +3,28 @@
> [...]
>    pkg-config,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "rlottie";
> -  version = "0.2";
> +  version = "unstable-20251001";

https://github.com/NixOS/nixpkgs/blob/c0166c2d9815a6ad94af8fff675c30e41b3dfd08/pkgs/README.md#versioning

```suggestion
  version = "0.2-unstable-20251001";
```
