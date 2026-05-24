From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.biopandas: fix numpy 2.4 compatibility
Date: Sun, 24 May 2026 16:56:03 +0000
Message-ID: <521225.rc3295000686@nixpkgs.nixlore.dev>
In-Reply-To: <521225.patch.29da54e3707f@nixpkgs.nixlore.dev>
References: <521225@nixpkgs.nixlore.dev> <521225.patch.29da54e3707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521225#discussion_r3295000686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biopandas/default.nix b/pkgs/development/python-modules/biopandas/default.nix
> @@ -22,6 +23,13 @@ buildPythonPackage rec {
>      hash = "sha256-dUeGjDDz9VA1NrFLGKy0ebaa+MU4c1tHi5YYkAspLRk=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/BioPandas/biopandas/commit/af3dabd5b958b947f2c9aa7cf580df26abed7ee0.patch";

Please vendor the unmerged PR
