From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Wed, 25 Feb 2026 16:02:30 +0000
Message-ID: <489592.rc2853924846@nixpkgs.nixlore.dev>
In-Reply-To: <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev> <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#discussion_r2853924846
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -26,40 +22,32 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "mapillary";
>      repo = "OpenSfM";
> -    rev = "7f170d0dc352340295ff480378e3ac37d0179f8e";
> -    sha256 = "sha256-l/HTVenC+L+GpMNnDgnSGZ7+Qd2j8b8cuTs3SmORqrg=";
> +    rev = "3a2041e28f10afe8e43ca6602f8dcf7db4679f5b";
> +    hash = "sha256-5Ufzn2DUjsmE8S5Ot3Qs7n0fJuzkVkH2ayX3jxtc4E4=";

```suggestion
    fetchSubmodules = true;
    hash = **"sha256-NZt3r5YEgzFO9OneIVPAYZVoahF2eTyMIP5GO5+yXVY=";**
```
