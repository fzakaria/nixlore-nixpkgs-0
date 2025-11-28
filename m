From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdread: 6.1.3 -> 7.0.1
Date: Fri, 28 Nov 2025 13:10:20 +0000
Message-ID: <465923.rc2571652189@nixpkgs.nixlore.dev>
In-Reply-To: <465923.patch.9ba29a2fd8c8@nixpkgs.nixlore.dev>
References: <465923@nixpkgs.nixlore.dev> <465923.patch.9ba29a2fd8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465923#discussion_r2571652189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvdread/default.nix b/pkgs/development/libraries/libdvdread/default.nix
> @@ -2,21 +2,31 @@
> [...]
>    pname = "libdvdread";
> -  version = "6.1.3";
> +  version = "7.0.1";
>  
>    src = fetchurl {
> -    url = "http://get.videolan.org/libdvdread/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-zjVFSZeiCMvlDpEjLw5z+xrDRxllgToTuHMKjxihU2k=";
> +    url = "http://get.videolan.org/libdvdread/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

```suggestion
    url = "http://get.videolan.org/libdvdread/${finalAttrs.version}/libdvdread-${finalAttrs.version}.tar.xz";
```
