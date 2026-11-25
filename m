From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.antspyx: init at 0.6.3
Date: Wed, 25 Nov 2026 00:54:27 +0000
Message-ID: <573660.rc4688708469@nixpkgs.nixlore.dev>
In-Reply-To: <573660.patch.913037aa7c5e@nixpkgs.nixlore.dev>
References: <573660@nixpkgs.nixlore.dev> <573660.patch.913037aa7c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573660#discussion_r4688708469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antspyx/default.nix b/pkgs/development/python-modules/antspyx/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    packaging
> +  ];
> +
> +  buildInputs = [
> +    itk
> +    # note VTK is not actually used by this package, but is still required at link time for some reason
> +    # (likely due to the default ITK in Nixpkgs enabling ITKVTKGlue)
> +    vtk

Should we rather propagate it in itk when that option is used?
