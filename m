From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Fri, 20 Mar 2026 06:17:52 +0000
Message-ID: <501437.rc2964165166@nixpkgs.nixlore.dev>
In-Reply-To: <501437.rc2964154206@nixpkgs.nixlore.dev>
References: <501437@nixpkgs.nixlore.dev> <501437.rc2964154206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501437#discussion_r2964165166
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -25,15 +24,14 @@ buildPythonPackage rec {
>      hash = "sha256-1dTcT84cDpP9V4tVrgW2MTYx4jQj0/tZiAuakC+orUQ=";
>    };
>  
> -  nativeBuildInputs = [
> -    flit-core
> +  build-system = [
> +    hatchling
>      pbr

part of the old build system maybe?
