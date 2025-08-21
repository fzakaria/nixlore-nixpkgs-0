From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Thu, 21 Aug 2025 10:47:55 +0000
Message-ID: <435382.rc2290654539@nixpkgs.nixlore.dev>
In-Reply-To: <435382.rc2289691112@nixpkgs.nixlore.dev>
References: <435382@nixpkgs.nixlore.dev> <435382.rc2289691112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435382#discussion_r2290654539
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -91,6 +93,7 @@
>    # we set mpiSupport to false by default.
>    mpiSupport ? false,
>    pythonSupport ? false,
> +  enableVtkDicom ? !stdenv.hostPlatform.isDarwin,

I have Tested the darwin build, it's okay
