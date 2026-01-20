From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages: fix darwin test failures
Date: Tue, 20 Jan 2026 13:09:11 +0000
Message-ID: <481916.rc2708289595@nixpkgs.nixlore.dev>
In-Reply-To: <481916.patch.e425f6497c55@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev> <481916.patch.e425f6497c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916#discussion_r2708289595
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-doctestplus/default.nix b/pkgs/development/python-modules/pytest-doctestplus/default.nix
> @@ -23,6 +23,10 @@ buildPythonPackage rec {
>      hash = "sha256-hKxTniN7BHDdIHqxNGOuvD7Rk5ChSh1Zn6fo6G+Uty4=";
>    };
>  
> +  patches = [
> +    ./ufunc-lineno.patch

Same, please add a comment.
