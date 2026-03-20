From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jenkinsapi: fix build
Date: Fri, 20 Mar 2026 06:12:53 +0000
Message-ID: <501437.rc2964154206@nixpkgs.nixlore.dev>
In-Reply-To: <501437.patch.3fd025cf5380@nixpkgs.nixlore.dev>
References: <501437@nixpkgs.nixlore.dev> <501437.patch.3fd025cf5380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501437#discussion_r2964154206
X-GitHub-Login: dotlambda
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

pbr isn't listed upstream
