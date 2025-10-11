From: "Bazinga9000" <Bazinga9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jugglinglab: add desktop entry
Date: Sat, 11 Oct 2025 22:44:09 +0000
Message-ID: <444855.rc2423195160@nixpkgs.nixlore.dev>
In-Reply-To: <444855.rc2423060255@nixpkgs.nixlore.dev>
References: <444855@nixpkgs.nixlore.dev> <444855.rc2423060255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444855#discussion_r2423195160
X-GitHub-Login: Bazinga9000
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

Upstream has a commit (https://github.com/jkboyce/jugglinglab/commit/eeead54fcb1c23e2a9a76967ecc687417e6cc0d0) not in this release that changes the entry, so I thought it prudent to generate a new known good entry that wouldn't need to be changed in a future update. 

I suppose it's better to just defer to upstream whenever possible though (and the required change would be a single character anyways) so I've switched to using the upstream entry.
