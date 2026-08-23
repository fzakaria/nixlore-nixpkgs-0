From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbs: 1.24.1 -> 3.3.1
Date: Sun, 23 Aug 2026 03:47:03 +0000
Message-ID: <554606.rc3837641324@nixpkgs.nixlore.dev>
In-Reply-To: <554606.patch.caa7fa5e09b7@nixpkgs.nixlore.dev>
References: <554606@nixpkgs.nixlore.dev> <554606.patch.caa7fa5e09b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554606#discussion_r3837641324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbs/package.nix b/pkgs/by-name/qb/qbs/package.nix
> @@ -1,41 +1,38 @@
> [...]
> -  libsForQt5,
> +  fetchgit,
> +  cmake,
> +  qt6,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "qbs";

```suggestion
```
nit
