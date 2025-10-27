From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.domain-name: 0.4.1 -> 0.5.0
Date: Mon, 27 Oct 2025 16:05:30 +0000
Message-ID: <455216.rc2466244027@nixpkgs.nixlore.dev>
In-Reply-To: <455216.patch.87a554621aeb@nixpkgs.nixlore.dev>
References: <455216@nixpkgs.nixlore.dev> <455216.patch.87a554621aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455216#discussion_r2466244027
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/domain-name/default.nix b/pkgs/development/ocaml-modules/domain-name/default.nix
> @@ -6,26 +6,25 @@
> [...]
> -
> -  src = fetchurl {
> -    url = "https://github.com/hannesm/domain-name/releases/download/v${version}/domain-name-${version}.tbz";
> -    sha256 = "sha256-Hboy81p81cyBh9IeLMIaC2Z6ZFRHoO7+V6/jyiW8RWY=";
> -  };
> +  version = "0.5.0";
>  
>    minimalOCamlVersion = "4.04";

```suggestion
```

This line is now redundant and can be removed.
