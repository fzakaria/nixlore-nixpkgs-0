From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] Update dogtail and add gnome-ponytail-daemon
Date: Fri, 07 Nov 2025 05:40:52 +0000
Message-ID: <446934.rc2501756789@nixpkgs.nixlore.dev>
In-Reply-To: <446934.patch.08224f36d3a5@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev> <446934.patch.08224f36d3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934#discussion_r2501756789
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
> @@ -13,27 +13,24 @@
> [...]
> -  #   sha256 = "0p5wfssvzr9w0bvhllzbbd8fnp4cca2qxcpcsc33dchrmh5n552x";
> -  # };
> -  src = fetchurl {
> -    url = "https://gitlab.com/dogtail/dogtail/raw/released/dogtail-0.9.10.tar.gz";
> -    sha256 = "EGyxYopupfXPYtTL9mm9ujZorvh8AGaNXVKBPWsGy3c=";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-VURwc8li710YRdEZcuIayVeSQEkN6CtON3C5qMOk+zs=";

```suggestion
    hash = "sha256-VURwc8li710YRdEZcuIayVeSQEkN6CtON3C5qMOk+zs=";
```
