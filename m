From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Mon, 26 Jan 2026 07:40:59 +0000
Message-ID: <483019.rc2726602920@nixpkgs.nixlore.dev>
In-Reply-To: <483019.rc2726499525@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev> <483019.rc2726499525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2726602920
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -43,6 +43,9 @@ buildPythonPackage rec {
>    # https://github.com/google/or-tools/commit/7f29b27840436e19b6530d5c7f23eeadd819bd3e
>    patches = [ ./pybind11.patch ];
>  
> +  # Tests disabled to speed up the build

Ok, I removed this (and the line after).
