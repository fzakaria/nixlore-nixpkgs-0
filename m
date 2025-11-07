From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odamex: 0.9.5 -> 11.1.1
Date: Fri, 07 Nov 2025 18:14:50 +0000
Message-ID: <457213.rc2504882198@nixpkgs.nixlore.dev>
In-Reply-To: <457213.patch.4557f56daf79@nixpkgs.nixlore.dev>
References: <457213@nixpkgs.nixlore.dev> <457213.patch.4557f56daf79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457213#discussion_r2504882198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
> @@ -3,21 +3,25 @@
> [...]
>    pname = "odamex";
> -  version = "0.9.5";
> +  version = "11.1.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.bz2";
> -    sha256 = "sha256-WBqO5fWzemw1kYlY192v0nnZkbIEVuWmjWYMy+1ODPQ=";
> +    url = "mirror://sourceforge/${pname}/${pname}-src-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/odamex/odamex-src-${version}.tar.gz";
```
this is an anti pattern
