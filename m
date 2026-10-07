From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gymnasium: 1.3.0 -> 1.4.0
Date: Wed, 07 Oct 2026 18:11:01 +0000
Message-ID: <570474.rc4210332441@nixpkgs.nixlore.dev>
In-Reply-To: <570474.rc4185483278@nixpkgs.nixlore.dev>
References: <570474@nixpkgs.nixlore.dev> <570474.rc4185483278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570474#discussion_r4210332441
X-GitHub-Login: pbsds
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

optional-dependencies is kinda just maintanance bitrot unless there is a reverse dependency that makes use of it
