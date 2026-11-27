From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Fri, 27 Nov 2026 20:12:34 +0000
Message-ID: <582441.rc4723314225@nixpkgs.nixlore.dev>
In-Reply-To: <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev> <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#discussion_r4723314225
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -132,28 +131,26 @@ let
> [...]
> -
> -    # 2025.2 update
> +    # initial TeX Live 2026 release
>      src = fetchurl {
> -      url = "https://github.com/TeX-Live/texlive-source/archive/refs/tags/svn74917.tar.gz";
> -      hash = "sha256-QgUN5LOFeD6Jt0ENF6Uwi516D8PH+TXZ+MCO8bCTHqE=";
> +      url = "mirror://texhistoric/systems/texlive/${year}/texlive-${year}0301-source.tar.xz";
> +      hash = "sha256-yxINMU086yOsYIrxfd0sYjr88CMx9ACg8l7q1bisHXA=";

I am not materially able to test this (I won't be able to run nixOS post-26.05 for another month), but in the meanwhile, binaries should be built from tag 2026.1, so you'll need to download the tarball from GitHub anyway.
