From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.1.2 -> 5.1.3
Date: Sun, 31 Aug 2025 12:13:56 +0000
Message-ID: <434745.rc2312433496@nixpkgs.nixlore.dev>
In-Reply-To: <434745.patch.61a503ea4397@nixpkgs.nixlore.dev>
References: <434745@nixpkgs.nixlore.dev> <434745.patch.61a503ea4397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434745#discussion_r2312433496
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davis/package.nix b/pkgs/by-name/da/davis/package.nix
> @@ -7,16 +7,16 @@
> [...]
>      repo = "davis";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Z2e5QRyyJeisWLi2tZJZNAXrO3/DL6v2Nvxd0+SC6EU=";
> +    hash = "sha256-2gM6G1ZqHOUNmFjo3icHdV7xX/kbi0MO98GDzsBTGGo=";
>    };
>  
> -  vendorHash = "sha256-ee3Gvg8rvX9jelmSVHjFltZz9R+7w2B8L4gjv3GaN/g=";
> +  vendorHash = "sha256-JFRY9Ze1bcdoYNLw7WbiG+KnaLBu8NOXYHRFlRSq4lE=";

I am getting:

```
error: hash mismatch in fixed-output derivation '/nix/store/shy8wi0a635qh7aqwilq6icw3997hwsw-davis-composer-vendor-5.1.3.drv':
         specified: sha256-JFRY9Ze1bcdoYNLw7WbiG+KnaLBu8NOXYHRFlRSq4lE=
            got:    sha256-RNvFviWu1ZNPWguzL9MbOsWctKfPeJGWZJ8Y2HDEXkI=
```

when I build this branch
