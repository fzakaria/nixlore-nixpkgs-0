From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bdd: unstable-2022-07-14 -> 0.5
Date: Mon, 22 Sep 2025 05:26:54 +0000
Message-ID: <444764.rc2366756562@nixpkgs.nixlore.dev>
In-Reply-To: <444764.patch.ac5215a85c82@nixpkgs.nixlore.dev>
References: <444764@nixpkgs.nixlore.dev> <444764.patch.ac5215a85c82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444764#discussion_r2366756562
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bdd/default.nix b/pkgs/development/ocaml-modules/bdd/default.nix
> @@ -5,33 +5,33 @@
> [...]
>  
> -buildDunePackage {
> +buildDunePackage rec {
>    pname = "bdd";
> -  version = "unstable-2022-07-14";
> +  version = "0.5";
>  
>    duneVersion = "3";

```suggestion
```

This redundant line can be removed.
