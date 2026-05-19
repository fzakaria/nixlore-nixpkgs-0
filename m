From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valgrind: 3.26.0 -> 3.27.0
Date: Tue, 19 May 2026 00:38:27 +0000
Message-ID: <512194.rc3263000730@nixpkgs.nixlore.dev>
In-Reply-To: <512194.patch.b54e4a6c055f@nixpkgs.nixlore.dev>
References: <512194@nixpkgs.nixlore.dev> <512194.patch.b54e4a6c055f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512194#discussion_r3263000730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
> @@ -11,11 +11,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "valgrind";
> -  version = "3.26.0";
> +  version = "3.27.0";
>  
>    src = fetchurl {
>      url = "https://sourceware.org/pub/${pname}/${pname}-${version}.tar.bz2";

```suggestion
    url = "https://sourceware.org/pub/valgrind/valgrind-${version}.tar.bz2";
```
