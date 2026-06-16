From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 09:23:37 +0000
Message-ID: <532236.rc3419543261@nixpkgs.nixlore.dev>
In-Reply-To: <532236.patch.c065263d5c55@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev> <532236.patch.c065263d5c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#discussion_r3419543261
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
> @@ -23,12 +23,12 @@
> [...]
>  buildPythonPackage rec {
>    pname = "comet-ml";
> -  version = "3.55.0";
> +  version = "3.58.1";
>  
>    src = fetchPypi {
>      pname = "comet_ml";
>      inherit version;

```suggestion
    inherit (finalAttrs) version;
```
