From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gymnasium: 1.3.0 -> 1.4.0
Date: Mon, 05 Oct 2026 15:03:23 +0000
Message-ID: <570474.rc4185483278@nixpkgs.nixlore.dev>
In-Reply-To: <570474.patch.53299310cc1e@nixpkgs.nixlore.dev>
References: <570474@nixpkgs.nixlore.dev> <570474.patch.53299310cc1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570474#discussion_r4185483278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gymnasium/default.nix b/pkgs/development/python-modules/gymnasium/default.nix
> @@ -36,15 +36,15 @@
> [...]
>      owner = "Farama-Foundation";
>      repo = "gymnasium";
>      tag = "v${version}";
> -    hash = "sha256-asQ/RqnmGRoVdwBkp4RIkqzGtQ7PnISt8/mRcXrNbBc=";
> +    hash = "sha256-RrAGkHogVizEnkbKG2rVXRIBJEOPd9U2n/XG2qZ5HR4=";
>    };
>  
>    build-system = [ setuptools ];

optional-dependencies is incomplete, but I am not sure if we should complete it or not.
