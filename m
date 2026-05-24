From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnat16Packages.{gprbuild{,-boot},gnatcoll-core}: fix build
Date: Sun, 24 May 2026 07:47:44 +0000
Message-ID: <523094.rc3294081479@nixpkgs.nixlore.dev>
In-Reply-To: <523094.rc3293874606@nixpkgs.nixlore.dev>
References: <523094@nixpkgs.nixlore.dev> <523094.rc3293874606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523094#discussion_r3294081479
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatcoll/core.nix b/pkgs/development/ada-modules/gnatcoll/core.nix
> @@ -33,8 +33,14 @@ stdenv.mkDerivation rec {
>      # Fix compilation with GNAT 12 https://github.com/AdaCore/gnatcoll-core/issues/88
>      (fetchpatch2 {
>        name = "gnatcoll-core-gnat-12.patch";
> -      url = "https://github.com/AdaCore/gnatcoll-core/commit/515db1c9f1eea8095f2d9ff9570159a78c981ec6.patch";
> -      sha256 = "1ghnkhp5fncb7qcmf59kyqvy0sd0pzf1phnr2z7b4ljwlkbmcp36";
> +      url = "https://github.com/AdaCore/gnatcoll-core/commit/515db1c9f1eea8095f2d9ff9570159a78c981ec6.patch?full_index=1";
> +      hash = "sha256-MXRCxu2tYGOr+0QJ0NPeJC37H0h2EKf3qggwkPD1368=";
> +    })

Good point, removed the patch.
