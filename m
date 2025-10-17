From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups-zj-58: 2018-02-2 -> 0-unstable-2019-04-28
Date: Fri, 17 Oct 2025 22:01:29 +0000
Message-ID: <452734.rc2441361262@nixpkgs.nixlore.dev>
In-Reply-To: <452734.patch.a7d34dcaa916@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev> <452734.patch.a7d34dcaa916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734#discussion_r2441361262
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
> @@ -3,31 +3,42 @@
> [...]
> +  cmake,
> +  pkg-config,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "cups-zj-58";
> -  version = "2018-02-22";
> +  version = "2019-04-28";

```suggestion
  version = "0-unstable-2019-04-28";
```
