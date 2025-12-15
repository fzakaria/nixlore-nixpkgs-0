From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xclim: init at 0.59.1
Date: Mon, 15 Dec 2025 10:20:54 +0000
Message-ID: <470973.rc2618814808@nixpkgs.nixlore.dev>
In-Reply-To: <470973.patch.c1fe6a13f1dd@nixpkgs.nixlore.dev>
References: <470973@nixpkgs.nixlore.dev> <470973.patch.c1fe6a13f1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470973#discussion_r2618814808
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xclim/default.nix b/pkgs/development/python-modules/xclim/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  pythonImportsCheck = [
> +    "xclim"
> +    "xclim.ensembles"
> +    "xclim.indices"
> +  ];
> +
> +  meta = {
> +    description = "An operational Python library supporting climate services, based on xarray";

```suggestion
    description = "Operational Python library supporting climate services, based on xarray";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
