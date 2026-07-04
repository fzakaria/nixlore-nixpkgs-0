From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: 6.7.0 -> 6.8.0
Date: Sat, 04 Jul 2026 21:24:12 +0000
Message-ID: <538423.rc3523872838@nixpkgs.nixlore.dev>
In-Reply-To: <538423.patch.e3aa4813c27b@nixpkgs.nixlore.dev>
References: <538423@nixpkgs.nixlore.dev> <538423.patch.e3aa4813c27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538423#discussion_r3523872838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -37,32 +37,16 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "plotly";
> -  version = "6.7.0";
> +  version = "6.8.0";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
if you don't mind.
