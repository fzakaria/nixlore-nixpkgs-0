From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: use gdalMinimal instead of gdal
Date: Fri, 09 Jan 2026 09:11:03 +0000
Message-ID: <478275.rc2675410343@nixpkgs.nixlore.dev>
In-Reply-To: <478275.rc2675256254@nixpkgs.nixlore.dev>
References: <478275@nixpkgs.nixlore.dev> <478275.rc2675256254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478275#discussion_r2675410343
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -111,6 +111,8 @@ let
>      adios2 = self.callPackage adios2.override { };
>      cgns = self.callPackage cgns.override { };
>      viskores = self.callPackage viskores.override { };
> +    gdal = self.callPackage gdal.override { useMinimalFeatures = true; };

Personly, i will use gdalMinimal as input driectly only if i don't need to override it. I should admit the commit message "vtk: use gdalMinimal" might be confusing as i have not use gdalMinimal as the input. Maybe "vtk: use gdal with minimalFeatures" matches better.
