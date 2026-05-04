From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 04 May 2026 07:37:13 +0000
Message-ID: <516273.rc3180010507@nixpkgs.nixlore.dev>
In-Reply-To: <516273.patch.979abde7fb20@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev> <516273.patch.979abde7fb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#discussion_r3180010507
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix b/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
> @@ -0,0 +1,13 @@
> +{ stdenv, fetchurl }:
> +let
> +  version = "0.9.11b0";
> +in
> +stdenv.mkDerivation {
> +  pname = "Darwin-Docs.py";
> +  inherit version;
> +  # Needs to be accessible at ${attrPath}.src.url

Can you expand these comments a bit? It's not very clear what they are referring to.
