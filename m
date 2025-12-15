From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xclim: init at 0.59.1
Date: Mon, 15 Dec 2025 10:39:45 +0000
Message-ID: <470973.rc2618878043@nixpkgs.nixlore.dev>
In-Reply-To: <470973.rc2618814808@nixpkgs.nixlore.dev>
References: <470973@nixpkgs.nixlore.dev> <470973.rc2618814808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470973#discussion_r2618878043
X-GitHub-Login: daspk04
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

Thanks, I have update it.
