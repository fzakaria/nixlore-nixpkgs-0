From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbc: 2.1 -> 2.2
Date: Mon, 16 Feb 2026 14:41:02 +0000
Message-ID: <488706.rc2812754687@nixpkgs.nixlore.dev>
In-Reply-To: <488706.patch.53aac841159e@nixpkgs.nixlore.dev>
References: <488706@nixpkgs.nixlore.dev> <488706.patch.53aac841159e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488706#discussion_r2812754687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbc/package.nix b/pkgs/by-name/sb/sbc/package.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "sbc";
> -  version = "2.1";
> +  version = "2.2";
>  
>    src = fetchurl {
>      url = "https://www.kernel.org/pub/linux/bluetooth/sbc-${finalAttrs.version}.tar.xz";
> -    sha256 = "sha256-QmYzyr18eYI2RDUW36gzW0fgBLDvN/8Qfgx+rTKZ/MI=";
> +    sha256 = "sha256-oa2nbvNeWvnC+9BjdU3J43qNmJQXxusezrsImxODrp4=";

```suggestion
    hash = "sha256-oa2nbvNeWvnC+9BjdU3J43qNmJQXxusezrsImxODrp4=";
```
