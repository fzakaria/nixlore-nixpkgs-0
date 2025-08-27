From: "dflores1" <dflores1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: 1.29 -> 1.30
Date: Wed, 27 Aug 2025 18:42:29 +0000
Message-ID: <433130.rc2305010400@nixpkgs.nixlore.dev>
In-Reply-To: <433130.rc2301868675@nixpkgs.nixlore.dev>
References: <433130@nixpkgs.nixlore.dev> <433130.rc2301868675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433130#discussion_r2305010400
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -63,19 +65,15 @@ python3Packages.buildPythonApplication rec {
> [...]
>  
>    optional-dependencies = {
>      dev = with python3Packages; [
>        pre-commit-hooks
>        pdoc3
>        pytest
> -      pytest-cov
> +      pytest-cov-stub

I will apply and test those suggestions.
