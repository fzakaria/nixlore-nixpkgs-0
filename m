From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mozjpeg-lossless-optimization: rename from snake case, do some cleanup
Date: Fri, 18 Jul 2025 14:06:28 +0000
Message-ID: <426394.rc2216130480@nixpkgs.nixlore.dev>
In-Reply-To: <426394.patch.77079b1b5d92@nixpkgs.nixlore.dev>
References: <426394@nixpkgs.nixlore.dev> <426394.patch.77079b1b5d92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426394#discussion_r2216130480
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix b/pkgs/development/python-modules/mozjpeg-lossless-optimization/default.nix
> @@ -10,35 +9,40 @@
> [...]
>      hash = "sha256-g2+QpV3F7wtu37qRJlA4a5r1J9yuJZcC99fDDy03JqU=";
>      fetchSubmodules = true;
>    };
>  
>    # This package needs cmake, but it is not the default builder
>    dontUseCmakeConfigure = true;
>  
> -  buildInputs = [ mozjpeg ];

The package seems to build mozjpeg from source, so we don't actually need a mozjpeg dependency here.
