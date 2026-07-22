From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffel-studio-bin: init into 19.05
Date: Wed, 22 Jul 2026 20:56:33 +0000
Message-ID: <438978.rc3633746864@nixpkgs.nixlore.dev>
In-Reply-To: <438978.rc3633702190@nixpkgs.nixlore.dev>
References: <438978@nixpkgs.nixlore.dev> <438978.rc3633702190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438978#discussion_r3633746864
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffel-studio-bin/package.nix b/pkgs/by-name/ei/eiffel-studio-bin/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "eiffelstudio-bin";
> +  version = "19.05";
> +  build = "103187";
> +  libraries = [ ];
> +  src = fetchzip {
> +    url = "mirror://sourceforge/eiffelstudio/EiffelStudio%20${finalAttrs.version}/Build_${finalAttrs.build}/Eiffel_${finalAttrs.version}_gpl_${finalAttrs.build}-${platform}.tar.bz2";
> +    hash = "sha256-Tt4u4hydiIXB7FQnaoE/GtJt0gYRMOaVdDDUgMrDJtU=";

Yes. But the archive contains different content for each platform, right? Then the hash needs to be specified per platform as well
