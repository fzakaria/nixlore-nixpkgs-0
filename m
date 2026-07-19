From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vtk: fix build with gdal-3.13; vtk_9_6: 9.6.0 -> 9.6.2; python3Packages.vtk: drop wslink; vtk: propagate qttools;
Date: Sun, 19 Jul 2026 21:16:04 +0000
Message-ID: <537721.rc3611370719@nixpkgs.nixlore.dev>
In-Reply-To: <537721.rc3602976361@nixpkgs.nixlore.dev>
References: <537721@nixpkgs.nixlore.dev> <537721.rc3602976361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537721#discussion_r3611370719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/default.nix b/pkgs/development/libraries/vtk/default.nix
> @@ -9,10 +8,16 @@ in
>    vtk_9_5 = mkVtk {
>      version = "9.5.2";
>      sourceSha256 = "sha256-zuZLmNJw/3MC2vHvE0WN/11awey0XUdyODX399ViyYk=";
> +    patches = [
> +      ./gdal-3.13-const-metadata.patch

The patch name is now speaking for itself, so this can be resolved.
