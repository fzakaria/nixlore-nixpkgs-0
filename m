From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 07 Nov 2026 15:52:47 +0000
Message-ID: <580697.rc4502581494@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4502294598@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4502294598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4502581494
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

This is the case
```
nixpkgs on  HEAD (5a7cf5c) [$] 
❯ nix-prefetch-github icsharpcode ILSpy --rev v11.2 --leave-dot-git --deep-clone
WARNING: --deep-clone was used. The resulting fetchFromGitHub directive might be non deterministic. Check https://github.com/NixOS/nixpkgs/issues/8567 for more information
WARNING: --leave-dot-git was used. The resulting fetchFromGitHub directive might be non deterministic. Check https://github.com/NixOS/nixpkgs/issues/8567 for more information
{
    "owner": "icsharpcode",
    "repo": "ILSpy",
    "rev": "c86190ef4e24f3137c13a9275316042842d2fada",
    "hash": "sha256-vrKIYCX560QRxSqyhdcu0EDT+ubmAnmF8odG2p+29nE=",
    "deepClone": true,
    "leaveDotGit": true
}

nixpkgs on  HEAD (5a7cf5c) [$] took 22s 
❯ nix-prefetch-github icsharpcode ILSpy --rev v11.2 --leave-dot-git --deep-clone
WARNING: --deep-clone was used. The resulting fetchFromGitHub directive might be non deterministic. Check https://github.com/NixOS/nixpkgs/issues/8567 for more information
WARNING: --leave-dot-git was used. The resulting fetchFromGitHub directive might be non deterministic. Check https://github.com/NixOS/nixpkgs/issues/8567 for more information
{
    "owner": "icsharpcode",
    "repo": "ILSpy",
    "rev": "c86190ef4e24f3137c13a9275316042842d2fada",
    "hash": "sha256-H808oO9g14eQDx2dsWQE0kzqTIgw4+gguxprOkC7WZw=",
    "deepClone": true,
    "leaveDotGit": true
}
```
