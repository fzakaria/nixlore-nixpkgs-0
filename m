From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.7.1 -> 2.8.4
Date: Fri, 28 Nov 2025 18:21:45 +0000
Message-ID: <466008.rc2572276278@nixpkgs.nixlore.dev>
In-Reply-To: <466008.rc2572257961@nixpkgs.nixlore.dev>
References: <466008@nixpkgs.nixlore.dev> <466008.rc2572257961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466008#discussion_r2572276278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
> @@ -39,11 +41,11 @@ in
> [...]
>    pname = "nfs-utils";
> -  version = "2.7.1";
> +  version = "2.8.4";
>  
>    src = fetchurl {
> -    url = "mirror://kernel/linux/utils/nfs-utils/${version}/${pname}-${version}.tar.xz";
> -    hash = "sha256-iFyUioSli8pBSPRZWI+ac2nbtA3MRm8E5FXGsQ/Qqkg=";
> +    url = "mirror://kernel/linux/utils/nfs-utils/${version}/nfs-utils-${version}.tar.xz";

It might help with future updates but not this time because @r-ryantm wouldn't have known to add dependencies.
