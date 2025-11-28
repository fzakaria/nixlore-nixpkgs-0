From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdvdread: 6.1.3 -> 7.0.1
Date: Fri, 28 Nov 2025 12:14:27 +0000
Message-ID: <465923.rc2571472645@nixpkgs.nixlore.dev>
In-Reply-To: <465923.patch.9ba29a2fd8c8@nixpkgs.nixlore.dev>
References: <465923@nixpkgs.nixlore.dev> <465923.patch.9ba29a2fd8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465923#discussion_r2571472645
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdvdread/default.nix b/pkgs/development/libraries/libdvdread/default.nix
> @@ -2,21 +2,31 @@
> [...]
> -  version = "6.1.3";
> +  version = "7.0.1";
>  
>    src = fetchurl {
> -    url = "http://get.videolan.org/libdvdread/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "sha256-zjVFSZeiCMvlDpEjLw5z+xrDRxllgToTuHMKjxihU2k=";
> +    url = "http://get.videolan.org/libdvdread/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";
> +    sha256 = "sha256-Lj4EowXBXDljqgOuG5qDwdI5iAAD/PPd6YbTlDNV1Ac=";

```suggestion
    hash = "sha256-Lj4EowXBXDljqgOuG5qDwdI5iAAD/PPd6YbTlDNV1Ac=";
```
