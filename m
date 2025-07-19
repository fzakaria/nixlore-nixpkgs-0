From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strawberry: move to pkgs/by-name
Date: Sat, 19 Jul 2025 19:21:20 +0000
Message-ID: <426686.rc2217423111@nixpkgs.nixlore.dev>
In-Reply-To: <426686.rc2217412222@nixpkgs.nixlore.dev>
References: <426686@nixpkgs.nixlore.dev> <426686.rc2217412222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426686#discussion_r2217423111
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2820,10 +2820,6 @@ with pkgs;
>  
>    sonobuoy = callPackage ../applications/networking/cluster/sonobuoy { };
>  
> -  strawberry-qt6 = qt6Packages.callPackage ../applications/audio/strawberry { };

I'll squash on merge.
