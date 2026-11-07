From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 07 Nov 2026 15:39:13 +0000
Message-ID: <580697.rc4502524998@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4502294598@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4502294598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4502524998
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -7,37 +7,71 @@
> [...]
> +  version = "11.2";
>  
>    src = fetchFromGitHub {
>      owner = "icsharpcode";
>      repo = "ILSpy";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-YkZEStCI6Omu8HgClm5qHnXxm5pKJVILtbydY8vAFic=";
> +    hash = "sha256-olflnm588sAYJODz0523SQjfVfhx+NWkJ2U3BcpfcvQ=";

Hmm this is weird

Nixpkgs Review
```
error: hash mismatch in fixed-output derivation '/nix/store/v63d0hnwlkkiy8nzz0894s2xnbav4brb-source.drv':
         specified: sha256-A0U5WbyWrSnRK/HOmsxBZtaONTKRksbSEnVMtri/vNo=
            got:    sha256-H808oO9g14eQDx2dsWQE0kzqTIgw4+gguxprOkC7WZw=
```

reran

```
error: hash mismatch in fixed-output derivation '/nix/store/v63d0hnwlkkiy8nzz0894s2xnbav4brb-source.drv':
         specified: sha256-A0U5WbyWrSnRK/HOmsxBZtaONTKRksbSEnVMtri/vNo=
            got:    sha256-vrKIYCX560QRxSqyhdcu0EDT+ubmAnmF8odG2p+29nE=
```

Building on your branch
```
error: hash mismatch in fixed-output derivation '/nix/store/v63d0hnwlkkiy8nzz0894s2xnbav4brb-source.drv':
         specified: sha256-A0U5WbyWrSnRK/HOmsxBZtaONTKRksbSEnVMtri/vNo=
            got:    sha256-AX0O8b0mhoZRz9yKXBsE3Yup3ZLgIy+Ijg1d3tdcJZQ=
```
