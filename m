From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] python3Packages.aio-geojson-client: 0.21 -> 2026.6.0
Date: Wed, 22 Jul 2026 00:22:29 +0000
Message-ID: <540649.rc3626569767@nixpkgs.nixlore.dev>
In-Reply-To: <540649.patch.3597324a1f0e@nixpkgs.nixlore.dev>
References: <540649@nixpkgs.nixlore.dev> <540649.patch.3597324a1f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540649#discussion_r3626569767
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aio-geojson-usgs-earthquakes/default.nix b/pkgs/development/python-modules/aio-geojson-usgs-earthquakes/default.nix
> @@ -11,15 +11,15 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "exxamalte";
>      repo = "python-aio-geojson-usgs-earthquakes";
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-UzLnctft/D38bqClqyyJ4b5GvVXM4CFSd6TypuLo0Y4=";

forgot to update the hash, will be fixed in https://github.com/NixOS/nixpkgs/pull/544312
