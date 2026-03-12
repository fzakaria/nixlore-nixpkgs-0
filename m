From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk_9_6: init at 9.6.0
Date: Thu, 12 Mar 2026 04:43:54 +0000
Message-ID: <496715.rc2922243284@nixpkgs.nixlore.dev>
In-Reply-To: <496715.rc2922098958@nixpkgs.nixlore.dev>
References: <496715@nixpkgs.nixlore.dev> <496715.rc2922098958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496715#discussion_r2922243284
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -113,6 +115,7 @@ let
>      viskores = self.callPackage viskores.override { };
>      gdal = self.callPackage gdal.override { useMinimalFeatures = true; };
>      pdal = self.callPackage pdal.override { };
> +    openusd = openusd.override { withMinimalFeatures = true; };

Thanks, can you leave this link in a comment so the override will eventually be removed?
