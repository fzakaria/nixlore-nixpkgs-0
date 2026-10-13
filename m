From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opytimark: 1.0.8 -> 3.0.2, unbreak
Date: Tue, 13 Oct 2026 20:22:04 +0000
Message-ID: <573255.rc4263605628@nixpkgs.nixlore.dev>
In-Reply-To: <573255.rc4262868685@nixpkgs.nixlore.dev>
References: <573255@nixpkgs.nixlore.dev> <573255.rc4262868685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573255#discussion_r4263605628
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opytimark/default.nix b/pkgs/development/python-modules/opytimark/default.nix
> @@ -2,49 +2,41 @@
> [...]
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "opytimark";
> -  version = "1.0.8";
> -  format = "setuptools";
> +  version = "3.0.2";
> +  pyproject = true;

It should be the default for python3Packages after the current staging-next iteration so it is not needed
