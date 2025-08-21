From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Thu, 21 Aug 2025 02:37:51 +0000
Message-ID: <435382.rc2289718706@nixpkgs.nixlore.dev>
In-Reply-To: <435382.rc2289691112@nixpkgs.nixlore.dev>
References: <435382@nixpkgs.nixlore.dev> <435382.rc2289691112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435382#discussion_r2289718706
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -91,6 +93,7 @@
>    # we set mpiSupport to false by default.
>    mpiSupport ? false,
>    pythonSupport ? false,
> +  enableVtkDicom ? !stdenv.hostPlatform.isDarwin,

The problem is the old PR didn't compile on Darwin and I have no test machine so I don't know if this is solved by your refactor somehow (or to debug it if not); see the [logs](https://github.com/NixOS/nixpkgs/pull/317335/checks?check_run_id=34498528094), so not sure how else to deal with this
