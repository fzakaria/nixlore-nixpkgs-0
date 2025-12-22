From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar-bookshelf1: move to live src on sourceforge
Date: Mon, 22 Dec 2025 15:56:24 +0000
Message-ID: <473054.rc2640372411@nixpkgs.nixlore.dev>
In-Reply-To: <473054.patch.b3bd72bfeaec@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev> <473054.patch.b3bd72bfeaec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054#discussion_r2640372411
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
> @@ -42,11 +42,11 @@
> [...]
>    pname = "polar-bookshelf1";
> -  version = "1.100.14";
> +  version = "1.100.13";
>  
>    src = fetchurl {
> -    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
> -    hash = "sha256-5xa+Nwu0p1x5DLn1GNI0HDt7GtBGoFQ/9qGTeq9uBgU=";
> +    url = "https://sourceforge.net/projects/polar-bookshelf.mirror/files/v${version}/polar-bookshelf-${version}-amd64.deb";

```suggestion
    url = "mirror://sourceforge/polar-bookshelf/v${version}/polar-bookshelf-${version}-amd64.deb";
```

I wonder if you can use something like this directly
