From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jugglinglab: add desktop entry
Date: Sat, 11 Oct 2025 17:28:59 +0000
Message-ID: <444855.rc2423060255@nixpkgs.nixlore.dev>
In-Reply-To: <444855.patch.0e6b17ec94a5@nixpkgs.nixlore.dev>
References: <444855@nixpkgs.nixlore.dev> <444855.patch.0e6b17ec94a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444855#discussion_r2423060255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
> @@ -65,6 +72,21 @@ maven.buildMavenPackage rec {
> [...]
> +      comment = "Juggling visualizer";
> +      categories = [
> +        "Simulation"
> +        "Sports"
> +        "Graphics"
> +      ];
> +    })
> +  ];

Why not use https://github.com/jkboyce/jugglinglab/blob/main/bin/packaging/debian/Juggling%20Lab.desktop and replace the path?
