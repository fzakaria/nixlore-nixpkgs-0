From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 21:09:30 +0000
Message-ID: <470777.rc2620857749@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.84535c82ca24@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.84535c82ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620857749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-ta/default.nix b/pkgs/development/python-modules/pandas-ta/default.nix
> @@ -14,16 +14,14 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "twopirllc";
> -    repo = "pandas-ta";
> -    tag = version;
> -    hash = "sha256-1s4/u0oN596VIJD94Tb0am3P+WGosRv9ihD+OIMdIBE=";
> +  src = fetchurl {
> +    url = "https://www.pandas-ta.dev/assets/zip/pandas_ta-${version}.tar.gz";

Since this seems to went kinda closed source, do we need to adjust meta?
