From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calligraplan: fix build for CMake 4
Date: Sat, 29 Nov 2025 16:11:23 +0000
Message-ID: <466300.rc2573079502@nixpkgs.nixlore.dev>
In-Reply-To: <466300.patch.1e72a6b3bc12@nixpkgs.nixlore.dev>
References: <466300@nixpkgs.nixlore.dev> <466300.patch.1e72a6b3bc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466300#discussion_r2573079502
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
> @@ -21,6 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-szPdRxbzJ2+nmgp+1FwmKZwHEDV8EtbDW/3jsw4J6HI=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/KDE/calligraplan/commit/cdd85c895b487a8b3837bf8b864103997e0af544.patch";

```suggestion
      url = "https://invent.kde.org/office/calligraplan/-/commit/cdd85c895b487a8b3837bf8b864103997e0af544.patch";
```
