From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-geocoder: init at 1.1.0
Date: Mon, 27 Jul 2026 16:21:14 +0000
Message-ID: <520015.rc3659003732@nixpkgs.nixlore.dev>
In-Reply-To: <520015.rc3246178389@nixpkgs.nixlore.dev>
References: <520015@nixpkgs.nixlore.dev> <520015.rc3246178389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520015#discussion_r3659003732
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photon-geocoder/package.nix b/pkgs/by-name/ph/photon-geocoder/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  gradle,
> +  makeWrapper,
> +  jre,
> +  javaOpts ? "-Xms16g -Xmx16g",

I guess it could be done by the user. As far as I know the wrapper will forward the provided arguments.
