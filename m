From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [10/10]
Date: Sat, 26 Sep 2026 13:15:58 +0000
Message-ID: <567139.rc4111474328@nixpkgs.nixlore.dev>
In-Reply-To: <567139.patch.b3d07af51326@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev> <567139.patch.b3d07af51326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139#discussion_r4111474328
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
> @@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Library of exchange-correlation functionals for density-functional theory";
>      mainProgram = "xc-info";
> -    homepage = "https://www.tddft.org/programs/Libxc/";
> +    homepage = "https://gitlab.com/libxc/libxc";

```suggestion
    homepage = "https://libxc.gitlab.io";
```
