From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keyboard: 0.13.5 -> 0.13.5-unstable-2023-01-31
Date: Sun, 15 Feb 2026 17:01:50 +0000
Message-ID: <486739.rc2809706703@nixpkgs.nixlore.dev>
In-Reply-To: <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
References: <486739@nixpkgs.nixlore.dev> <486739.patch.2ecb74d7731f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486739#discussion_r2809706703
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
> @@ -4,16 +4,18 @@
> [...]
> +buildPythonPackage {
>    pname = "keyboard";
> -  version = "0.13.5";
> +  version = "0.13.5-unstable-2023-01-31";
>    format = "setuptools";
>  
> +  # the commit tagged v0.13.5 on github actually has version 0.13.4,
> +  # and fetchPypi reports 404 error; very strange!

Move this above `version = `, it makes more sense.
