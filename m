From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Mon, 26 Jan 2026 07:43:31 +0000
Message-ID: <483019.rc2726608108@nixpkgs.nixlore.dev>
In-Reply-To: <483019.rc2726008190@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev> <483019.rc2726008190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2726608108
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -124,6 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
>      ./gscip-scip10.patch
>    ];
>  
> +  # Deactivating all tests for speed and to unblock the Python 3.14 build.

I guess I got fed up with waiting 30 to 40 minutes for a "nix review" the seventh or eighth time just to see it failing in the end. :/ But I removed those two lines now.
