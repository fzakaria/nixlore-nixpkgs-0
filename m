From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtabmap: split dev output
Date: Thu, 01 Oct 2026 14:13:57 +0000
Message-ID: <569009.rc4156402791@nixpkgs.nixlore.dev>
In-Reply-To: <569009.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
References: <569009@nixpkgs.nixlore.dev> <569009.patch.fbc0670fbf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569009#discussion_r4156402791
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
> @@ -86,6 +93,22 @@ stdenv.mkDerivation (finalAttrs: {
>      vtk
>    ];
> 
> +  # PCLConfig.cmake is installed to share/pcl-<version> rather than lib/cmake,
> +  # so it isn't moved to dev by default. It finds its prefix two levels up,
> +  # which is then dev: right for headers, so only the libraries need pointing
> +  # back at out.

shorten
