From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strawberry: move to pkgs/by-name
Date: Sat, 19 Jul 2025 18:42:11 +0000
Message-ID: <426686.rc2217412222@nixpkgs.nixlore.dev>
In-Reply-To: <426686.patch.f90b013049e5@nixpkgs.nixlore.dev>
References: <426686@nixpkgs.nixlore.dev> <426686.patch.f90b013049e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426686#discussion_r2217412222
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2820,10 +2820,6 @@ with pkgs;
>  
>    sonobuoy = callPackage ../applications/networking/cluster/sonobuoy { };
>  
> -  strawberry-qt6 = qt6Packages.callPackage ../applications/audio/strawberry { };

Looks like `strawberry-qt6` is gone without an alias being added in pkgs/top-level/aliases.nix?
