From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygments: 2.19.1 -> 2.19.2
Date: Fri, 25 Jul 2025 18:13:13 +0000
Message-ID: <428030.rc2231746485@nixpkgs.nixlore.dev>
In-Reply-To: <428030.patch.2f9f0ac7054e@nixpkgs.nixlore.dev>
References: <428030@nixpkgs.nixlore.dev> <428030.patch.2f9f0ac7054e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428030#discussion_r2231746485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
> @@ -15,14 +15,14 @@
>  let
>    pygments = buildPythonPackage rec {
>      pname = "pygments";
> -    version = "2.19.1";
> +    version = "2.19.2";
>      pyproject = true;
>  
>      disabled = pythonOlder "3.8"; # 2.18.0 requirement

```suggestion
```
This can be removed
