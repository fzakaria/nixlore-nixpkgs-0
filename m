From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: 20211109 -> 1.0.1
Date: Sat, 21 Mar 2026 19:26:43 +0000
Message-ID: <497786.rc2970037061@nixpkgs.nixlore.dev>
In-Reply-To: <497786.patch.b21b0ab66bd0@nixpkgs.nixlore.dev>
References: <497786@nixpkgs.nixlore.dev> <497786.patch.b21b0ab66bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497786#discussion_r2970037061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libamplsolver/package.nix b/pkgs/by-name/li/libamplsolver/package.nix
> @@ -7,11 +7,11 @@
>  
>  stdenv.mkDerivation {
>    pname = "libamplsolver";
> -  version = "20211109";
> +  version = "20251121";
>  
>    src = fetchurl {
>      url = "https://ampl.com/netlib/ampl/solvers.tgz";

```suggestion
    url = "https://web.archive.org/web/20260321192612/https://portal.ampl.com/~dmg/netlib/ampl/solvers.tgz";
```
