From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: update/fix
Date: Tue, 28 Oct 2025 09:00:34 +0000
Message-ID: <456350.rc2468577358@nixpkgs.nixlore.dev>
In-Reply-To: <456350.patch.f39a477c9d18@nixpkgs.nixlore.dev>
References: <456350@nixpkgs.nixlore.dev> <456350.patch.f39a477c9d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456350#discussion_r2468577358
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -44,26 +44,31 @@
> [...]
> -    hash = "sha256-jozcLFGVSfw8G12oSxHjqUyFtAfENgIByID+omk08mU=";
> +    rev = "aa785fe4ab3d52450a5e51eb73585ac9bbcc8798";
> +    hash = "sha256-TngfItArYtm8243DdYkQlkfc/MBTZGYrf08hfloWRWk=";
>      fetchSubmodules = true; # Only really need sanitizers-cmake and MCAD and manifold
>    };
>  
> -  patches = [ ./test.diff ];
> +  patches = [ ];

I guess you want also to remove that file, and maybe remove that line
