From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdal: 2.8.4 -> 2.9.2
Date: Fri, 26 Sep 2025 07:11:28 +0000
Message-ID: <436159.rc2381116415@nixpkgs.nixlore.dev>
In-Reply-To: <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev> <436159.patch.5bee35852445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159#discussion_r2381116415
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
> @@ -118,6 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Removed in GDAL 3.11
>      "pdal_io_gdal_writer_test"

Should this be conditional on whether PDAL is built with GDAL 3.11 or newer?
