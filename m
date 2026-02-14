From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: fix build, move off of Python310
Date: Sat, 14 Feb 2026 18:03:16 +0000
Message-ID: <489434.rc2807756680@nixpkgs.nixlore.dev>
In-Reply-To: <489434.patch.2df2932c29ed@nixpkgs.nixlore.dev>
References: <489434@nixpkgs.nixlore.dev> <489434.patch.2df2932c29ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489434#discussion_r2807756680
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
>      re2
>    ];
>  
> +  patches = [
> +    ./headers.patch
> +  ];
> +

```suggestion
```
