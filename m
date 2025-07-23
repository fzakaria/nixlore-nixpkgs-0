From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tup: fuse readirplus patch
Date: Wed, 23 Jul 2025 02:03:37 +0000
Message-ID: <427602.rc2224156471@nixpkgs.nixlore.dev>
In-Reply-To: <427602.patch.93fe7025b4f3@nixpkgs.nixlore.dev>
References: <427602@nixpkgs.nixlore.dev> <427602.patch.93fe7025b4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427602#discussion_r2224156471
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
> @@ -35,7 +35,10 @@ stdenv.mkDerivation rec {
>      sqlite
>    ];
>  
> -  patches = [ ./fusermount-setuid.patch ];
> +  patches = [
> +    ./fusermount-setuid.patch
> +    ./fuse_fs.patch

```suggestion
    # Taken from https://github.com/gittup/tup/issues/518#issuecomment-3014825681
    ./fix_newer_fuse3_file_reads.patch
```
