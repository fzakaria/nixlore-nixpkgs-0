From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-utils: 2.7.1 -> 2.8.4
Date: Fri, 28 Nov 2025 18:07:12 +0000
Message-ID: <466008.rc2572257961@nixpkgs.nixlore.dev>
In-Reply-To: <466008.patch.1748fe92284c@nixpkgs.nixlore.dev>
References: <466008@nixpkgs.nixlore.dev> <466008.patch.1748fe92284c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466008#discussion_r2572257961
X-GitHub-Login: raboof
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

I wonder if it wouldn't be even better to get it from sources at https://git.linux-nfs.org/?p=steved/nfs-utils.git;a=summary instead of relying on the tarball
