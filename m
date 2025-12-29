From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mustache: 3.1.0 -> 3.3.0
Date: Mon, 29 Dec 2025 20:10:46 +0000
Message-ID: <474697.rc2651690902@nixpkgs.nixlore.dev>
In-Reply-To: <474697.patch.11a30544ee43@nixpkgs.nixlore.dev>
References: <474697@nixpkgs.nixlore.dev> <474697.patch.11a30544ee43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474697#discussion_r2651690902
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mustache/default.nix b/pkgs/development/ocaml-modules/mustache/default.nix
> @@ -5,26 +5,28 @@
> [...]
> +  ounit2,
>  }:
>  
>  buildDunePackage rec {
>    pname = "mustache";
> -  version = "3.1.0";
> +  version = "3.3.0";
>    duneVersion = "3";

```suggestion
```

This redundant line can be removed.
