From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.datalad-next: 1.5.0 -> 0.unstable-2025-07-04
Date: Sat, 13 Sep 2025 11:17:56 +0000
Message-ID: <442567.rc2346402471@nixpkgs.nixlore.dev>
In-Reply-To: <442567.patch.1e283c758c37@nixpkgs.nixlore.dev>
References: <442567@nixpkgs.nixlore.dev> <442567.patch.1e283c758c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442567#discussion_r2346402471
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -13,34 +13,32 @@
> [...]
>    webdavclient3,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "datalad-next";
> -  version = "1.5.0";
> +  version = "0-unstable-2025-07-04";

```suggestion
  version = "1.5.0-unstable-2025-07-04";
```
