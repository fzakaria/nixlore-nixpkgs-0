From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-base: 0.12.6 -> 0.13.0
Date: Thu, 16 Oct 2025 07:51:33 +0000
Message-ID: <452128.rc2434927675@nixpkgs.nixlore.dev>
In-Reply-To: <452128.patch.b8a82c51eb95@nixpkgs.nixlore.dev>
References: <452128@nixpkgs.nixlore.dev> <452128.patch.b8a82c51eb95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452128#discussion_r2434927675
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykalman/default.nix b/pkgs/development/python-modules/pykalman/default.nix
> @@ -23,12 +24,16 @@ buildPythonPackage rec {
>  
>    build-system = [ setuptools ];
>  
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +

This is not required to use `pythonRelaxDeps`.
