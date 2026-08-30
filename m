From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sextractor: init at unstable-2026-03-11
Date: Sun, 30 Aug 2026 01:09:02 +0000
Message-ID: <498950.rc3888134306@nixpkgs.nixlore.dev>
In-Reply-To: <498950.patch.c1996c29ac6c@nixpkgs.nixlore.dev>
References: <498950@nixpkgs.nixlore.dev> <498950.patch.c1996c29ac6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498950#discussion_r3888134306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sextractor/package.nix b/pkgs/by-name/se/sextractor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "sextractor";
> +    rev = "1fd40628fec352b8ca394dee111696299bddfcb6";
> +    hash = "sha256-9NY8o7/BRb+KIG4tD+vIjxaEQ7zEgnA2MUSovDew+gY=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/astromatic/sextractor/pull/93.patch";

Since this PR is not merged, we must vendor the patch
