From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carburetor: 5.0.0 -> 5.1.1
Date: Tue, 22 Jul 2025 14:06:27 +0000
Message-ID: <427457.rc2222656891@nixpkgs.nixlore.dev>
In-Reply-To: <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
References: <427457@nixpkgs.nixlore.dev> <427457.patch.c87da712e4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427457#discussion_r2222656891
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carburetor/package.nix b/pkgs/by-name/ca/carburetor/package.nix
> @@ -28,16 +28,9 @@ python3Packages.buildPythonApplication {
> [...]
>  
> -  patches = [
> -    (fetchpatch2 {
> -      url = "https://framagit.org/tractor/carburetor/-/commit/620b70288942497abc20ad26c043b593f66e9e3b.diff";
> -      hash = "sha256-oFKLjvu+fwgyU4FIUb2K8jwXOP34P3pEazOhofwveJw=";
> -    })
> -  ];
> -

It was a patch from main that's included on this release so I removed it.
